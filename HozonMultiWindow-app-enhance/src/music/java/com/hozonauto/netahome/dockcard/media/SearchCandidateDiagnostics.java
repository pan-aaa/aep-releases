package com.hozonauto.netahome.dockcard.media;

import java.text.Normalizer;
import java.util.Arrays;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;

/** Diagnostic projection only. Groups have meaning within one request, never across tracks. */
final class SearchCandidateDiagnostics {
    private static final int HEADER=4, WIDTH=8, LIMIT=3;
    private static final String[] HEAD={"track_duration_ms","returned_bucket","candidate_count","match_outcome"};
    private static final String[] ROW={"id_group","title_pass","valid_pass","artist_pass",
            "duration_ms","duration_diff_ms","album_relation","eligible"};
    private SearchCandidateDiagnostics() { }

    static void record(OfflineMusicDiagnostics.Trace trace,JSONArray songs,LyricProtocol.Track track,int outcome) {
        try {
            if(track==null || track.durationMs<=0 || track.durationMs>Integer.MAX_VALUE) return;
            int[] values=new int[HEADER+WIDTH*LIMIT];
            Arrays.fill(values,-1);
            values[0]=(int)track.durationMs;
            values[1]=songs==null?0:Math.min(4,songs.length());
            values[2]=songs==null?0:Math.min(LIMIT,songs.length());
            values[3]=outcome;
            long[] ids=new long[LIMIT];
            int groups=0;
            String title=normalize(track.title),artist=normalize(track.artist),album=normalizeAlbum(track.album);
            for(int i=0;i<values[2];i++) {
                JSONObject song=songs.optJSONObject(i);
                if(song==null) continue;
                int offset=HEADER+i*WIDTH;
                long id=song.optLong("id",0);
                int group=0;
                if(id>0) {
                    for(int j=0;j<groups;j++) if(ids[j]==id) { group=j+1;break; }
                    if(group==0) { ids[groups]=id;group=++groups; }
                }
                values[offset]=group;
                values[offset+1]=title.equals(normalize(song.optString("name","")))?1:0;
                long duration=song.optLong("duration",song.optLong("dt",0));
                boolean durationValid=duration>0 && duration<=Integer.MAX_VALUE;
                JSONArray singers=song.optJSONArray("artists");
                if(singers==null) singers=song.optJSONArray("ar");
                boolean fieldsValid=id>0 && durationValid && singers!=null && singers.length()>0 && singers.length()<=16;
                values[offset+2]=fieldsValid?1:0;
                if(durationValid) {
                    values[offset+4]=(int)duration;
                    values[offset+5]=(int)Math.abs(duration-track.durationMs);
                }
                if(singers!=null && singers.length()>0 && singers.length()<=16) {
                    StringBuilder joined=new StringBuilder();
                    boolean equal=false,bounded=true;
                    for(int j=0;j<singers.length();j++) {
                        JSONObject singer=singers.optJSONObject(j);
                        String name=singer==null?"":singer.optString("name","");
                        if(name.length()>512) { bounded=false;break; }
                        String normalized=normalize(name);
                        equal|=artist.equals(normalized);
                        joined.append(normalized);
                    }
                    if(bounded) values[offset+3]=equal || artist.contentEquals(joined)?1:0;
                }
                JSONObject candidateAlbum=song.optJSONObject("album");
                if(candidateAlbum==null) candidateAlbum=song.optJSONObject("al");
                String candidate=normalizeAlbum(candidateAlbum==null?null:candidateAlbum.optString("name",null));
                // 0 missing either side; 1 same normalized name; 2 different. Neither is identity proof.
                values[offset+6]=album.isEmpty() || candidate.isEmpty()?0:album.equals(candidate)?1:2;
                values[offset+7]=values[offset+1]==1 && fieldsValid && values[offset+3]==1
                        && values[offset+5]>=0 && values[offset+5]<=8000?1:0;
            }
            OfflineMusicDiagnostics.searchCandidates(trace,values);
        } catch(Throwable ignored) {
            try { LyricDiagnosticStore.captureFailure(); }
            catch(Throwable diagnosticUnavailable) { /* Diagnostics must not escape to search. */ }
        }
    }

    private static String normalizeAlbum(String value) {
        return value==null || value.length()>512?"":normalize(value);
    }

    /** Exactly the current comparison spelling, used for diagnostics only. */
    private static String normalize(String value) {
        if(value==null || value.length()>2048) return "";
        return Normalizer.normalize(value,Normalizer.Form.NFKC).toLowerCase(Locale.ROOT)
                .replaceAll("[\\p{Z}\\s\\p{Punct}、，；]+","");
    }

    static boolean valid(int[] values) {
        if(values==null || values.length!=HEADER+WIDTH*LIMIT || values[0]<=0 || values[1]<0
                || values[1]>4 || values[2]!=Math.min(LIMIT,values[1]) || values[3]<0 || values[3]>3) return false;
        for(int i=0;i<LIMIT;i++) {
            int o=HEADER+i*WIDTH;
            if(i>=values[2]) {
                for(int j=0;j<WIDTH;j++) if(values[o+j]!=-1) return false;
                continue;
            }
            if(values[o]==-1) {
                for(int j=0;j<WIDTH;j++) if(values[o+j]!=-1) return false;
                continue;
            }
            if(values[o]<0 || values[o]>i+1 || values[o+1]<0 || values[o+1]>1
                    || values[o+2]<0 || values[o+2]>1 || values[o+3]<-1 || values[o+3]>1
                    || values[o+4]<-1 || values[o+4]==0 || values[o+5]<-1
                    || values[o+6]<0 || values[o+6]>2 || values[o+7]<0 || values[o+7]>1) return false;
            if((values[o+4]<0)!=(values[o+5]<0)) return false;
            if(values[o+4]>0 && Math.abs((long)values[o+4]-values[0])!=values[o+5]) return false;
            boolean eligible=values[o+1]==1 && values[o+2]==1 && values[o+3]==1
                    && values[o+5]>=0 && values[o+5]<=8000;
            if(values[o+7]!=(eligible?1:0)) return false;
        }
        return true;
    }

    static String fields(int[] values) {
        StringBuilder text=new StringBuilder();
        for(int i=0;i<HEADER;i++) text.append(' ').append(HEAD[i]).append('=').append(values[i]);
        for(int i=0;i<LIMIT;i++) for(int j=0;j<WIDTH;j++)
            text.append(" c").append(i).append('_').append(ROW[j]).append('=').append(values[HEADER+i*WIDTH+j]);
        return text.toString();
    }
}
