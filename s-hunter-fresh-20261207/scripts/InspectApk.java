import java.io.File;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.TreeSet;
import com.android.tools.smali.dexlib2.DexFileFactory;
import com.android.tools.smali.dexlib2.Opcodes;
import com.android.tools.smali.dexlib2.dexbacked.DexBackedDexFile;
import com.android.tools.smali.dexlib2.iface.ClassDef;
import com.android.tools.smali.dexlib2.iface.Method;
import com.android.tools.smali.dexlib2.iface.MultiDexContainer;
import com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction;
import com.android.tools.smali.dexlib2.iface.reference.MethodReference;

/** Offline APK readback: every original class, the complete generated family, and exact host calls. */
public final class InspectApk {
    private static final String OWN = "Lcom/hozonauto/multiwindow/fresh/";
    private static final String HELPER = "Lcom/hozonauto/adas/DrivingStatusHelper;";
    private static final String INDICATOR = "Lcom/hozonauto/adas/view/AdasNnpView;";
    private static Map<String, ClassDef> read(String path, List<String> entries) throws Exception {
        Map<String, ClassDef> result = new TreeMap<>();
        MultiDexContainer container = DexFileFactory.loadDexContainer(new File(path), new Opcodes(28, -1));
        for (Object entry : container.getDexEntryNames()) {
            String name = (String) entry; entries.add(name);
            DexBackedDexFile dex = container.getEntry(name).getDexFile();
            for (int i = 0; i < dex.classSection.size(); i++) {
                ClassDef type = (ClassDef) dex.classSection.get(i);
                if (result.put(type.getType(), type) != null) throw new IllegalStateException("duplicate class");
            }
        }
        if (entries.isEmpty()) throw new IllegalStateException("no DEX");
        return result;
    }
    private static String descriptor(MethodReference method) {
        StringBuilder value = new StringBuilder(method.getDefiningClass()).append("->").append(method.getName()).append('(');
        for (Object parameter : method.getParameterTypes()) value.append(parameter);
        return value.append(')').append(method.getReturnType()).toString();
    }
    private static int calls(ClassDef type, boolean direct, String from, String to) {
        int count = 0;
        Iterable methods = direct ? type.getDirectMethods() : type.getVirtualMethods();
        for (Object value : methods) {
            Method method = (Method) value;
            if (!descriptor(method).equals(from) || method.getImplementation() == null) continue;
            for (Object instruction : method.getImplementation().getInstructions()) {
                if (!(instruction instanceof ReferenceInstruction)) continue;
                Object reference = ((ReferenceInstruction) instruction).getReference();
                if (reference instanceof MethodReference && descriptor((MethodReference) reference).equals(to)) count++;
            }
        }
        return count;
    }
    private static void verifyCall(ClassDef type, String from, String to) {
        if (type == null || calls(type, true, from, to) + calls(type, false, from, to) != 1)
            throw new IllegalStateException("host call mismatch: " + from);
    }
    public static void main(String[] args) throws Exception {
        if (args.length != 3) throw new IllegalArgumentException("original-apk unsigned-apk generated-dex");
        List<String> oldEntries = new ArrayList<>(), apkEntries = new ArrayList<>(), generatedEntries = new ArrayList<>();
        Map<String, ClassDef> original = read(args[0], oldEntries);
        Map<String, ClassDef> apk = read(args[1], apkEntries);
        Map<String, ClassDef> generated = read(args[2], generatedEntries);
        TreeSet<String> expected = new TreeSet<>(original.keySet());
        for (String name : generated.keySet()) {
            if (!name.startsWith(OWN) || !expected.add(name)) throw new IllegalStateException("unexpected generated type");
        }
        if (generated.size() != 34 || !apk.keySet().equals(expected)) throw new IllegalStateException("APK class closure mismatch");
        verifyCall(apk.get(HELPER), HELPER + "->updateNnpState(I)V", OWN + "SrNaming;->onNnpRaw(I)V");
        verifyCall(apk.get(INDICATOR), INDICATOR + "->nnpIconSetImage(Landroid/graphics/drawable/Drawable;)V",
                OWN + "SrNaming;->applyIndicator(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V");
        verifyCall(apk.get(OWN + "MusicDirectory$ManageButton;"),
                OWN + "MusicDirectory$ManageButton;->onClick(Landroid/view/View;)V",
                OWN + "MusicDirectory$ManageButton;->submit(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V");
        System.out.println("originalClasses=" + original.size() + " generatedClasses=" + generated.size()
                + " apkClasses=" + apk.size() + " originalDex=" + oldEntries.size() + " apkDex=" + apkEntries.size());
        System.out.println("completeClassSet=true exactHostCalls=true musicEntry=true behavioralVerification=false");
        for (String type : generated.keySet()) System.out.println(type);
    }
}
