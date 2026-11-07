import java.io.*;
import java.nio.file.*;
import java.nio.charset.StandardCharsets;
import java.util.*;
import java.util.regex.Pattern;
import com.android.tools.smali.dexlib2.Opcodes;
import com.android.tools.smali.dexlib2.dexbacked.DexBackedDexFile;
import com.android.tools.smali.dexlib2.iface.*;
import com.android.tools.smali.dexlib2.iface.instruction.*;
import com.android.tools.smali.baksmali.BaksmaliOptions;
import com.android.tools.smali.baksmali.Adaptors.ClassDefinition;
import com.android.tools.smali.baksmali.formatter.BaksmaliWriter;

/** Read-only inspection of installed APK DEX; never invokes application code. */
public final class InspectMediaDex {
  public static void main(String[] args) throws Exception {
    Path out = Paths.get(args[1]); Files.createDirectories(out);
    Pattern needle = Pattern.compile("lyric|lrc|MediaMetadata|MediaSession|onSessionEvent|sendSessionEvent|qplay|openapi|IAudioSource", Pattern.CASE_INSENSITIVE);
    DexBackedDexFile dex = new DexBackedDexFile(new Opcodes(30, -1), Files.readAllBytes(Paths.get(args[0])), 0);
    int classes = 0, selected = 0;
    try (BufferedWriter index = Files.newBufferedWriter(out.resolve("index.tsv"), StandardCharsets.UTF_8)) {
      for (Object object : dex.classSection) {
        ClassDef cls = (ClassDef)object; classes++;
        String type = cls.getType();
        if (args.length > 2 && !Pattern.compile(args[2]).matcher(type).find()) continue;
        boolean match = needle.matcher(type).find() || type.startsWith("Lof/") || type.contains("/third/api/");
        Set<String> hits = new TreeSet<>();
        List<Method> methods = new ArrayList<>();
        for (Object m : cls.getDirectMethods()) methods.add((Method)m);
        for (Object m : cls.getVirtualMethods()) methods.add((Method)m);
        for (Method method : methods) {
          if (needle.matcher(method.getName()).find()) { match=true; hits.add(method.getName()); }
          MethodImplementation impl=method.getImplementation();
          if (impl != null) for (Object instruction : impl.getInstructions()) {
            Instruction insn=(Instruction)instruction;
            if (insn instanceof ReferenceInstruction) {
              String ref=((ReferenceInstruction)insn).getReference().toString();
              if (needle.matcher(ref).find()) { match=true; hits.add(ref.replace('\t',' ').replace('\n',' ')); }
            }
          }
        }
        if (args.length > 2) match=true;
        if (!match || type.startsWith("Landroid/") || type.startsWith("Landroidx/")) continue;
        Path file=out.resolve(type.substring(1,type.length()-1)+".smali"); Files.createDirectories(file.getParent());
        try (BufferedWriter raw=Files.newBufferedWriter(file, StandardCharsets.UTF_8)) {
          new ClassDefinition(new BaksmaliOptions(), cls).writeTo(new BaksmaliWriter(raw));
        }
        index.write(type+"\t"+String.join(" | ",hits)); index.newLine(); selected++;
      }
    }
    System.out.println("classes="+classes+" selected="+selected);
  }
}
