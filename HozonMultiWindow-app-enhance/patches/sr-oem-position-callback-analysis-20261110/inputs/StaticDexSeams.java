import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;
import java.util.regex.Pattern;
import com.android.tools.smali.dexlib2.Opcodes;
import com.android.tools.smali.dexlib2.dexbacked.DexBackedDexFile;
import com.android.tools.smali.dexlib2.iface.*;
import com.android.tools.smali.dexlib2.iface.instruction.*;
import com.android.tools.smali.baksmali.BaksmaliOptions;
import com.android.tools.smali.baksmali.Adaptors.ClassDefinition;
import com.android.tools.smali.baksmali.formatter.BaksmaliWriter;

/** DEX data reader only; never loads or executes target application classes. */
public final class StaticDexSeams {
  public static void main(String[] args) throws Exception {
    Path out = Paths.get(args[1]).toAbsolutePath().normalize();
    Path root = Paths.get("E:/muwindown/HozonMultiWindow-app-enhance/.work/car1-sr-framework-20261110T122639").toAbsolutePath().normalize();
    if (!out.startsWith(root) || Files.exists(out)) throw new IllegalArgumentException("Fresh isolated output required");
    Files.createDirectories(out);
    Pattern selected = Pattern.compile(args[2]), refs = Pattern.compile(args[3]);
    DexBackedDexFile dex = new DexBackedDexFile(new Opcodes(30, -1), Files.readAllBytes(Paths.get(args[0])), 0);
    int count = 0, extracted = 0, references = 0;
    try (BufferedWriter types = Files.newBufferedWriter(out.resolve("types.tsv"), StandardCharsets.UTF_8);
         BufferedWriter methods = Files.newBufferedWriter(out.resolve("methods.tsv"), StandardCharsets.UTF_8);
         BufferedWriter fields = Files.newBufferedWriter(out.resolve("fields.tsv"), StandardCharsets.UTF_8);
         BufferedWriter uses = Files.newBufferedWriter(out.resolve("references.tsv"), StandardCharsets.UTF_8)) {
      types.write("type\tsuper\tinterfaces\taccess\tsource\n");
      methods.write("method\taccess\thasCode\n");
      fields.write("field\taccess\n");
      uses.write("caller\tcodeUnitOffset\topcode\treference\n");
      for (Object entry : dex.classSection) {
        ClassDef cls = (ClassDef)entry;
        count++;
        types.write(cls.getType()+"\t"+cls.getSuperclass()+"\t"+String.join(",", cls.getInterfaces())+"\t"+cls.getAccessFlags()+"\t"+cls.getSourceFile()+"\n");
        List<Field> declaredFields = new ArrayList<Field>();
        for (Object f : cls.getStaticFields()) declaredFields.add((Field)f);
        for (Object f : cls.getInstanceFields()) declaredFields.add((Field)f);
        for (Field field : declaredFields) fields.write(field.toString()+"\t"+field.getAccessFlags()+"\n");
        List<Method> declaredMethods = new ArrayList<Method>();
        for (Object m : cls.getDirectMethods()) declaredMethods.add((Method)m);
        for (Object m : cls.getVirtualMethods()) declaredMethods.add((Method)m);
        for (Method method : declaredMethods) {
          MethodImplementation body = method.getImplementation();
          methods.write(method.toString()+"\t"+method.getAccessFlags()+"\t"+(body!=null)+"\n");
          if (body == null) continue;
          int offset = 0;
          for (Object item : body.getInstructions()) {
            Instruction insn = (Instruction)item;
            if (insn instanceof ReferenceInstruction) {
              String ref = ((ReferenceInstruction) insn).getReference().toString();
              if (refs.matcher(ref).find()) {
                uses.write(method.toString()+"\t"+offset+"\t"+insn.getOpcode()+"\t"+ref.replace('\t',' ').replace('\n',' ')+"\n");
                references++;
              }
            }
            offset += insn.getCodeUnits();
          }
        }
        if (!selected.matcher(cls.getType()).find()) continue;
        Path file = out.resolve("smali").resolve(cls.getType().substring(1,cls.getType().length()-1)+".smali").normalize();
        if (!file.startsWith(out)) throw new IllegalArgumentException("Type escapes output");
        Files.createDirectories(file.getParent());
        try (BufferedWriter raw = Files.newBufferedWriter(file,StandardCharsets.UTF_8)) {
          new ClassDefinition(new BaksmaliOptions(),cls).writeTo(new BaksmaliWriter(raw));
        }
        extracted++;
      }
    }
    System.out.println("classes="+count+" extracted="+extracted+" references="+references);
  }
}
