import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.List;
import com.android.tools.smali.dexlib2.Opcodes;
import com.android.tools.smali.dexlib2.dexbacked.DexBackedDexFile;
import com.android.tools.smali.dexlib2.iface.ClassDef;
import com.android.tools.smali.dexlib2.iface.Method;
import com.android.tools.smali.dexlib2.iface.instruction.Instruction;
import com.android.tools.smali.dexlib2.iface.instruction.OffsetInstruction;
import com.android.tools.smali.dexlib2.iface.instruction.SwitchPayload;
import com.android.tools.smali.dexlib2.iface.instruction.SwitchElement;

/** Read the existing signed artifact's method; no app execution or assembly. */
public final class InspectSwitch {
    public static void main(String[] args) throws Exception {
        DexBackedDexFile dex = new DexBackedDexFile(new Opcodes(28, -1), Files.readAllBytes(Paths.get(args[0])), 0);
        int found = 0;
        for (Object value : dex.classSection) {
            ClassDef cls = (ClassDef) value;
            if (!cls.getType().equals("Lcom/hozonauto/netahome/dockcard/media/MediaManager;")) continue;
            for (Object item : cls.getVirtualMethods()) {
                Method method = (Method) item;
                if (!method.getName().equals("getSourceName") || !method.getReturnType().equals("Ljava/lang/String;")
                        || method.getParameterTypes().size() != 1 || !method.getParameterTypes().get(0).toString().equals("I")) continue;
                found++;
                if (method.getImplementation() == null) throw new IllegalStateException("Missing implementation");
                List<Integer> addresses = new ArrayList<>();
                int offset = 0, switchOffset = -1, payloadOffset = -1, paddingOffset = -1;
                Instruction previous = null;
                for (Object instruction : method.getImplementation().getInstructions()) {
                    Instruction insn = (Instruction) instruction;
                    addresses.add(offset);
                    String name = insn.getOpcode().name;
                    System.out.println("instruction=" + offset + "," + name + ",units=" + insn.getCodeUnits());
                    if (name.equals("packed-switch")) {
                        if (switchOffset >= 0) throw new IllegalStateException("Multiple switches");
                        switchOffset = offset;
                        payloadOffset = offset + ((OffsetInstruction) insn).getCodeOffset();
                    }
                    if (name.equals("nop")) {
                        if (paddingOffset >= 0 || previous == null || !previous.getOpcode().name.equals("return-object"))
                            throw new IllegalStateException("Unexpected nop");
                        paddingOffset = offset;
                    }
                    if (insn instanceof SwitchPayload) {
                        if (!name.equals("packed-switch-payload") || offset != payloadOffset || (offset & 1) != 0
                                || paddingOffset != offset - 1 || (paddingOffset & 1) != 1)
                            throw new IllegalStateException("Not the expected aligned payload");
                        List<? extends SwitchElement> elements = ((SwitchPayload) insn).getSwitchElements();
                        if (elements.size() != 10) throw new IllegalStateException("Case count changed");
                        for (int i = 0; i < elements.size(); i++) {
                            SwitchElement e = elements.get(i);
                            int target = switchOffset + e.getOffset();
                            if (e.getKey() != i + 1 || target >= paddingOffset || !addresses.contains(target))
                                throw new IllegalStateException("Bad case target");
                            System.out.println("case=" + e.getKey() + ",target=" + target);
                        }
                    }
                    previous = insn;
                    offset += insn.getCodeUnits();
                }
                if (switchOffset < 0 || paddingOffset < 0 || payloadOffset < 0) throw new IllegalStateException("Missing switch/padding");
                if (!method.getImplementation().getTryBlocks().isEmpty()) throw new IllegalStateException("Unexpected exception region");
                System.out.println("verified=registers:" + method.getImplementation().getRegisterCount()
                        + ",switch:" + switchOffset + ",padding:" + paddingOffset + ",payload:" + payloadOffset);
            }
        }
        if (found != 1) throw new IllegalStateException("Expected exactly one method");
    }
}
