package com.hozonauto.multiwindow.collection;

import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.channels.FileLock;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.*;

/** Single-writer, crash-recoverable six-volume nav-collection store. Legacy files are never owned. */
final class NavLogStore {
    static final String DIR = "/storage/emulated/0/Download/zq-log/Mutwindown/nav-collection";
    static final long VOLUME_BYTES = 200000000L;
    static final int MAX_FILES = 6, SEALED_FILES = 5;
    private static final long MIN_FREE = 100000000L, RESUME_FREE = 150000000L;
    private static final String PREFIX = "navcollect-v2-";
    private String session;
    private boolean lowSpace;
    private File current;
    private long sequence;
    private long stateGeneration;
    // Only a checkpoint from a fully committed append may authorize the fast path.
    private String committedCheckpoint;

    private static String smallSignature(File root, File file, int limit) throws IOException {
        checked(root,file);
        if (!file.exists()) return "absent";
        if (!file.isFile() || file.length()>limit) throw new IOException("managed_sidecar_corruption");
        ByteArrayOutputStream bytes=new ByteArrayOutputStream();
        try(FileInputStream in=new FileInputStream(file)) {
            byte[] buffer=new byte[1024]; int n;
            while((n=in.read(buffer))!=-1) {
                if(bytes.size()+n>limit) throw new IOException("managed_sidecar_corruption");
                bytes.write(buffer,0,n);
            }
        }
        // ISO-8859-1 is a reversible byte mapping; sha256 hashes its stable UTF-8 encoding.
        return Long.toString(bytes.size())+":"+sha256(new String(bytes.toByteArray(),StandardCharsets.ISO_8859_1));
    }
    private String checkpoint(File root) throws IOException {
        String active="none";
        if(current!=null) {
            checked(root,current);
            if(!owned(root,current)) throw new IOException("managed_corruption");
            active=current.getName()+":"+current.length()+":"+current.lastModified();
        }
        return smallSignature(root,ownerFile(root),128)+"|"+smallSignature(root,state(root),65536)
            +"|"+smallSignature(root,stateBackup(root),65536)+"|"+root.lastModified()+"|"+active;
    }
    private static void validateRecord(byte[] bytes) throws IOException {
        int lineBytes=0;
        for(byte value:bytes) {
            if(++lineBytes>32768) throw new IOException("sample_line_budget");
            if(value==10) lineBytes=0;
        }
        if(lineBytes!=0) throw new IOException("sample_incomplete_line");
    }

    NavLogStore(String sessionId) { session = safeSession(sessionId); }
    private static String safeSession(String s) {
        return s != null && s.matches("[0-9a-f]{32}") ? s : UUID.randomUUID().toString().replace("-", "");
    }
    private static void checked(File root, File path) throws IOException {
        File r=root.getCanonicalFile(), q=path.getCanonicalFile();
        if (!r.equals(root.getAbsoluteFile()) || !q.getParentFile().equals(r)) throw new IOException("path_changed");
    }
    private static boolean managedName(File path) {
        return path.getName().matches("navcollect-v2-[0-9a-f]{32}-[0-9]{20}\\.jsonl");
    }
    private static boolean owned(File root, File path) throws IOException {
        if (!managedName(path)) return false;
        checked(root,path); return path.isFile() && path.length() <= VOLUME_BYTES;
    }
    private static File state(File root) throws IOException { File f=new File(root,".navcollect-v2.state"); checked(root,f); return f; }
    private static File stateBackup(File root) throws IOException { File f=new File(root,".navcollect-v2.state.bak"); checked(root,f); return f; }
    private static File ownerFile(File root) throws IOException { File f=new File(root,".navcollect-v2.owner"); checked(root,f); return f; }
    private static String line(String k,String v) { return k+"="+v+String.valueOf((char)10); }
    private static String stateBody(String owner,long next,String active,long size,long generation) {
        StringBuilder b=new StringBuilder();
        b.append(line("version","2")); b.append(line("owner",owner));
        b.append(line("next",Long.toString(next))); b.append(line("active",active));
        b.append(line("active_size",Long.toString(size))); b.append(line("generation",Long.toString(generation)));
        return b.toString();
    }
    private static String sha256(String s) throws IOException {
        try {
            byte[] d=MessageDigest.getInstance("SHA-256").digest(s.getBytes(StandardCharsets.UTF_8));
            StringBuilder b=new StringBuilder(); for(byte x:d) b.append(String.format(Locale.ROOT,"%02x",x & 255)); return b.toString();
        } catch(NoSuchAlgorithmException e) { throw new IOException("sha256_unavailable",e); }
    }
    private static final class StateData { final Properties props; final long generation; StateData(Properties p,long g){props=p;generation=g;} }
    private static StateData readState(File f) throws IOException {
        if(!f.isFile() || f.length()>65536) return null;
        Properties p=new Properties(); try(FileInputStream in=new FileInputStream(f)){p.load(in);} catch(IOException e){return null;}
        String owner=p.getProperty("owner"), active=p.getProperty("active"), checksum=p.getProperty("checksum");
        long next,generation,size; try { next=Long.parseLong(p.getProperty("next","0")); generation=Long.parseLong(p.getProperty("generation","0")); size=Long.parseLong(p.getProperty("active_size","0")); } catch(Exception e){return null;}
        if(!"2".equals(p.getProperty("version")) || owner==null || !owner.matches("[0-9a-f]{32}") || active==null || checksum==null || generation<0) return null;
        String body=stateBody(owner,next,active,size,generation); if(!checksum.equals(sha256(body))) return null;
        return new StateData(p,generation);
    }

    synchronized String sessionId() {
        File root = new File(DIR); File owner = new File(root, ".navcollect-v2.owner");
        try { if (owner.isFile() && owner.length() <= 128) { StringBuilder b = new StringBuilder(); try (FileInputStream in = new FileInputStream(owner)) { int c; while ((c = in.read()) != -1 && b.length() <= 128) b.append((char)c); } String persisted = b.toString().trim(); if (persisted.matches("[0-9a-f]{32}")) session = persisted; } } catch (Throwable ignored) {}
        return session;
    }
    synchronized void append(String record) throws IOException {
        byte[] bytes=record.getBytes(StandardCharsets.UTF_8);
        if (bytes.length==0 || bytes.length>NavSnapshot.MAX_BYTES) throw new IOException("sample_budget");
        validateRecord(bytes);
        File root=new File(DIR).getCanonicalFile();
        if (!root.exists() && !root.mkdirs()) throw new IOException("directory_unavailable");
        if (!root.isDirectory()) throw new IOException("directory_unavailable");
        long free=root.getUsableSpace();
        if (free<MIN_FREE || (lowSpace && free<RESUME_FREE)) { lowSpace=true; throw new IOException("low_space"); }
        lowSpace=false;
        File lockPath=new File(root,".navcollect-v2.lock"); checked(root,lockPath);
        try (RandomAccessFile lf=new RandomAccessFile(lockPath,"rw")) {
            FileLock lock=lf.getChannel().tryLock(); if (lock==null) throw new IOException("writer_busy");
            try {
                if(committedCheckpoint==null || !committedCheckpoint.equals(checkpoint(root))) {
                    committedCheckpoint=null;
                    recover(root);
                }
                // Failure after this point must never reuse a prior successful checkpoint.
                committedCheckpoint=null;
                if (current==null || current.length()+bytes.length>VOLUME_BYTES) {
                    if (current!=null) seal(root,current);
                    rotate(root);
                }
                if (current==null || current.length()+bytes.length>VOLUME_BYTES) throw new IOException("volume_budget");
                long before=current.length();
                try (FileOutputStream out=new FileOutputStream(current,true)) { out.write(bytes); out.flush(); out.getFD().sync(); }
                long after=current.length(); if (after-before!=bytes.length) throw new IOException("append_uncertain");
                persist(root,current,false);
                committedCheckpoint=checkpoint(root);
            } finally {
                try { lock.release(); }
                catch(IOException failure) { committedCheckpoint=null; throw failure; }
                catch(RuntimeException failure) { committedCheckpoint=null; throw failure; }
            }
        } catch(IOException failure) { committedCheckpoint=null; throw failure; }
          catch(RuntimeException failure) { committedCheckpoint=null; throw failure; }
          catch(Error failure) { committedCheckpoint=null; throw failure; }
    }
    private void recover(File root) throws IOException {
        current=null;
        File sf=state(root), bak=stateBackup(root); Properties props=new Properties(); boolean loaded=false; boolean sealedState=false;
        File of=ownerFile(root);
        if(of.exists() && (!of.isFile() || of.length()>128)) throw new IOException("managed_owner_corruption");
        // A present owner sidecar is authoritative. Any unreadable, empty, malformed,
        // or non-regular owner file fails closed; never fall back to a random session.
        if(of.isFile() && of.length()<=128) try(FileInputStream in=new FileInputStream(of)) {
            byte[] b=new byte[(int)of.length()]; int n=in.read(b);
            String persisted=new String(b,0,n,StandardCharsets.US_ASCII).trim();
            if(!persisted.matches("[0-9a-f]{32}")) throw new IOException("managed_owner_corruption");
            session=persisted;
        } catch(IOException e) { throw new IOException("managed_owner_corruption",e); }
        StateData primary=readState(sf), backup=readState(bak), chosen=null;
        if(of.isFile() && ((primary!=null && !session.equals(primary.props.getProperty("owner")))
                || (backup!=null && !session.equals(backup.props.getProperty("owner")))))
            throw new IOException("managed_owner_mismatch");
        if(primary!=null && backup!=null && !primary.props.getProperty("owner").equals(backup.props.getProperty("owner")))
            throw new IOException("managed_owner_mismatch");
        if(primary!=null && backup!=null) chosen=primary.generation>=backup.generation?primary:backup;
        else chosen=primary!=null?primary:backup;
        if(chosen!=null){ props=chosen.props; loaded=true; stateGeneration=chosen.generation; }
        String owner=props.getProperty("owner");
        if(!of.isFile() && owner!=null && owner.matches("[0-9a-f]{32}")) session=owner;
        String name=props.getProperty("active");
        sealedState=loaded && name!=null && name.length()==0;
        if (name!=null && name.matches("navcollect-v2-[0-9a-f]{32}-[0-9]{20}\\.jsonl")) { File f=new File(root,name); if (owned(root,f) && f.getName().startsWith(PREFIX+session+"-")) current=f; }
        sequence=0; try { sequence=Long.parseLong(props.getProperty("next","0")); } catch(Exception ignored) {}
        File[] all=root.listFiles(); if(all==null) throw new IOException("directory_unreadable");
        final long sealedNext=sequence;
        long best=-1; File bestFile=null;
        for(File f:all) if(managedName(f)) {
            checked(root,f);
            if(!f.isFile()) throw new IOException("managed_corruption");
            if(f.length()>VOLUME_BYTES) throw new IOException("managed_corruption");
            String ownerName=f.getName().substring(PREFIX.length(),PREFIX.length()+32);
            // A name alone never admits another owner or unjournalled existing pool.
            if((!of.isFile() && !loaded) || !ownerName.equals(session)) throw new IOException("managed_owner_mismatch");
            try { long n=Long.parseLong(f.getName().substring(PREFIX.length()+33,PREFIX.length()+53)); if(n>sequence) sequence=n; if(n>best){best=n;bestFile=f;} } catch(Exception ignored) { throw new IOException("managed_corruption"); }
        }
        // The highest valid owned sequence is authoritative; a stale sidecar active
        // must never send a restarted writer back to an older volume.
        if(sealedState && best>sealedNext) {
            // A trusted sealed checkpoint next=N plus its unique same-owner N+1
            // file is the create-success/state-commit-failure window. Reuse it;
            // rotating again would evict a second complete historical volume.
            if(sealedNext<0 || sealedNext==Long.MAX_VALUE || best!=sealedNext+1)
                throw new IOException("managed_sequence_ambiguity");
            current=bestFile;
            sealedState=false;
        }
        if(!sealedState && bestFile!=null) current=bestFile;
        if(sealedState) current=null;
        if (current!=null) { long good=validBoundary(current); if (good<current.length()) {
                try(RandomAccessFile raf=new RandomAccessFile(current,"rw")){ raf.setLength(good); raf.getFD().sync(); }
            } }
    }
    private long sequenceFor(File f) { try { String n=f.getName(); return Long.parseLong(n.substring(n.length()-25,n.length()-6)); } catch(Exception e) { return -1; } }
    private long validBoundary(File f) throws IOException {
        long pos=0, line=0; byte[] buf=new byte[8192];
        try(FileInputStream in=new FileInputStream(f)) {
            int n;
            while((n=in.read(buf))!=-1) for(int i=0;i<n;i++) {
                line++;
                // Do not silently delete a complete malformed line and its successors.
                if(line>32768) throw new IOException("managed_line_corruption");
                if(buf[i]==10) { pos += line; line=0; }
            }
        }
        return line==0 ? pos : pos;
    }
    private void seal(File root,File f) throws IOException { persist(root,f,true); current=null; }
    private void rotate(File root) throws IOException {
        ArrayList<File> files=new ArrayList<File>(); File[] all=root.listFiles(); if(all==null) throw new IOException("directory_unreadable");
        for(File f:all) if(owned(root,f)) {
            if(!f.getName().startsWith(PREFIX+session+"-")) throw new IOException("managed_owner_mismatch");
            files.add(f);
        }
        Collections.sort(files,Comparator.comparing(File::getName));
        while(files.size()>=MAX_FILES) { File old=files.get(0); if(!old.delete()) throw new IOException("rotation_failed"); files.remove(0); }
        for(int i=0;i<32;i++){ long n=++sequence; File f=new File(root,String.format(Locale.ROOT,PREFIX+"%s-%020d.jsonl",session,n)); checked(root,f); if(f.createNewFile()){ current=f; persist(root,f,false); return; } }
        throw new IOException("name_conflict");
    }
    private void persist(File root,File active,boolean sealed) throws IOException {
        File of=ownerFile(root);
        if(!of.exists()) {
            File ot=new File(root,".navcollect-v2.owner.tmp"); checked(root,ot);
            try(FileOutputStream out=new FileOutputStream(ot,false)){ out.write(session.getBytes(StandardCharsets.US_ASCII)); out.flush(); out.getFD().sync(); }
            if(!ot.renameTo(of)) { if(!of.exists()) throw new IOException("owner_commit_uncertain"); ot.delete(); }
        }
        File tmp=new File(root,".navcollect-v2.state.tmp"); checked(root,tmp);
        long generation=stateGeneration+1; String body=stateBody(session,sequence,sealed?"":active.getName(),sealed?0:active.length(),generation);
        try(FileOutputStream out=new FileOutputStream(tmp,false)){ out.write((body+line("checksum",sha256(body))).getBytes(StandardCharsets.UTF_8)); out.flush(); out.getFD().sync(); }
        File sf=state(root), bak=stateBackup(root);
        if(sf.exists() && !sf.renameTo(bak)) throw new IOException("state_backup_uncertain");
        if(!tmp.renameTo(sf)){ if(bak.exists()) bak.renameTo(sf); throw new IOException("state_commit_uncertain"); }
        if(bak.exists()) bak.delete(); stateGeneration=generation;
    }
}
