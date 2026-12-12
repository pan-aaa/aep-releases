import java.io.File;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.HashSet;
import java.util.Set;
import com.android.tools.smali.dexlib2.Opcodes;
import com.android.tools.smali.dexlib2.dexbacked.DexBackedDexFile;
import com.android.tools.smali.dexlib2.iface.ClassDef;
import com.android.tools.smali.baksmali.Baksmali;
import com.android.tools.smali.baksmali.BaksmaliOptions;

/** 使用 APKtool 2.12.1 的公开 smali API 读取实际 DEX。 */
public final class HostRuntimeDex {
    public static void main(String[] args) throws Exception {
        if (args.length != 2) throw new IllegalArgumentException("需要 DEX 与输出目录");
        DexBackedDexFile dex = new DexBackedDexFile(
                new Opcodes(28, -1), Files.readAllBytes(Paths.get(args[0])), 0);
        Set<String> names = new HashSet<>();
        for (Object value : dex.classSection) {
            ClassDef definition = (ClassDef) value;
            if (!names.add(definition.getType())) {
                throw new IllegalStateException("DEX 内重复类: " + definition.getType());
            }
        }
        BaksmaliOptions options = new BaksmaliOptions(); options.localsDirective = true; Baksmali.disassembleDexFile(dex, new File(args[1]), 1, options);
        for (String name : names) {
            File output = new File(args[1], name.substring(1, name.length() - 1) + ".smali");
            if (!output.isFile()) throw new IllegalStateException("DEX 类未完整输出: " + name);
        }
        System.out.println("classes=" + names.size());
    }
}
