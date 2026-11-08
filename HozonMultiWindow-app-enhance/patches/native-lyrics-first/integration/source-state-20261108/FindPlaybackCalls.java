import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.List;
import java.util.regex.Pattern;
import com.android.tools.smali.dexlib2.Opcodes;
import com.android.tools.smali.dexlib2.dexbacked.DexBackedDexFile;
import com.android.tools.smali.dexlib2.iface.ClassDef;
import com.android.tools.smali.dexlib2.iface.Method;
import com.android.tools.smali.dexlib2.iface.MethodImplementation;
import com.android.tools.smali.dexlib2.iface.instruction.Instruction;
import com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction;

/** Static invocation inventory; does not load or execute player classes. */
public final class FindPlaybackCalls {
    public static void main(String[] args) throws Exception {
        Pattern selected = Pattern.compile("->(setDataSource|setPreloadDataSource|setContentWithSourceCustom)\\(");
        DexBackedDexFile dex = new DexBackedDexFile(new Opcodes(30, -1), Files.readAllBytes(Paths.get(args[0])), 0);
        List<String> rows = new ArrayList<String>();
        int count = 0;
        for (Object entry : dex.classSection) {
            ClassDef type = (ClassDef) entry;
            count++;
            List<Method> methods = new ArrayList<Method>();
            for (Object entryMethod : type.getDirectMethods()) methods.add((Method) entryMethod);
            for (Object entryMethod : type.getVirtualMethods()) methods.add((Method) entryMethod);
            for (Method method : methods) {
                MethodImplementation body = method.getImplementation();
                if (body == null) continue;
                int offset = 0;
                for (Object entryInstruction : body.getInstructions()) {
                    Instruction instruction = (Instruction) entryInstruction;
                    if (instruction instanceof ReferenceInstruction) {
                        String reference = ((ReferenceInstruction) instruction).getReference().toString();
                        if (selected.matcher(reference).find()) {
                            rows.add(method.toString() + "\t" + offset + "\t" + reference);
                        }
                    }
                    offset += instruction.getCodeUnits();
                }
            }
        }
        Files.write(Paths.get(args[1]), rows, StandardCharsets.UTF_8);
        System.out.println("classes=" + count + " matchedInstructions=" + rows.size());
    }
}
