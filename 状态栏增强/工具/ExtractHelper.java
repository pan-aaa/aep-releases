import java.io.*;
import java.nio.file.*;
import com.android.tools.smali.dexlib2.*;
import com.android.tools.smali.dexlib2.iface.*;
import com.android.tools.smali.baksmali.*;
import com.android.tools.smali.baksmali.Adaptors.*;
import com.android.tools.smali.baksmali.formatter.*;

/** Extract all classes from this task's small helper DEX, never the original full APK. */
public class ExtractHelper {
    public static void main(String[] args) throws Exception {
        var container = DexFileFactory.loadDexContainer(new File(args[0]), new Opcodes(28, -1));
        for (Object name : container.getDexEntryNames()) {
            for (Object raw : container.getEntry((String) name).getDexFile().classSection) {
                ClassDef cls = (ClassDef) raw;
                if (!cls.getType().startsWith("Lcom/hozonauto/systemui/sr/"))
                    throw new IllegalArgumentException("unexpected helper owner: " + cls.getType());
                Path path = Path.of(args[1], cls.getType().substring(1, cls.getType().length() - 1) + ".smali");
                Files.createDirectories(path.getParent());
                var options = new BaksmaliOptions();
                options.debugInfo = false;
                options.localsDirective = true;
                try (Writer writer = Files.newBufferedWriter(path)) {
                    new ClassDefinition(options, cls).writeTo(new BaksmaliWriter(writer));
                }
                System.out.println(cls.getType());
            }
        }
    }
}
