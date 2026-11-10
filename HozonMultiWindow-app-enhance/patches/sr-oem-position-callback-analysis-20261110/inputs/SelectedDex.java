import java.io.File;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.Set;
import com.android.tools.smali.dexlib2.Opcodes;
import com.android.tools.smali.dexlib2.dexbacked.DexBackedDexFile;
import com.android.tools.smali.dexlib2.iface.ClassDef;
import com.android.tools.smali.util.ClassFileNameHandler;
import com.android.tools.smali.baksmali.Baksmali;
import com.android.tools.smali.baksmali.BaksmaliOptions;

/** Read actual DEX while emitting only the explicitly pinned comparison classes. */
public final class SelectedDex {
    public static void main(String[] args) throws Exception {
        if (args.length != 3) throw new IllegalArgumentException("dex output wanted");
        final Opcodes opcodes = new Opcodes(28, -1);
        DexBackedDexFile dex = new DexBackedDexFile(opcodes, Files.readAllBytes(Paths.get(args[0])), 0);
        Set<String> wanted = new HashSet<>(Files.readAllLines(Paths.get(args[2])));
        final Set<ClassDef> selected = new LinkedHashSet<>();
        for (Object value : dex.classSection) {
            ClassDef cls = (ClassDef)value;
            if (wanted.contains(cls.getType())) selected.add(cls);
        }
        File root = new File(args[1]);
        root.mkdirs();
        ClassFileNameHandler handler = new ClassFileNameHandler(root);
        BaksmaliOptions options = new BaksmaliOptions();
        for (ClassDef cls : selected)
            if (!Baksmali.access$000(cls, handler, options))
                throw new IllegalStateException("Selected class disassembly failed "+cls.getType());
        for (ClassDef cls : selected) {
            String name = cls.getType();
            if (!new File(args[1], name.substring(1, name.length()-1)+".smali").isFile())
                throw new IllegalStateException("Missing selected class "+name);
        }
        System.out.println("selected_classes="+selected.size());
    }
}
