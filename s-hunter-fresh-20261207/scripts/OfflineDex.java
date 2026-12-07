import java.io.File;
import com.android.tools.smali.baksmali.Baksmali;
import com.android.tools.smali.baksmali.BaksmaliOptions;
import com.android.tools.smali.dexlib2.DexFileFactory;
import com.android.tools.smali.dexlib2.Opcodes;
import com.android.tools.smali.dexlib2.iface.MultiDexContainer;

/** Thin adapter to the pinned apktool library; its bundled CLI Main has no main method. */
public final class OfflineDex {
    public static void main(String[] args) throws Exception {
        if (args.length != 2) throw new IllegalArgumentException("input-dex output-dir");
        MultiDexContainer container = DexFileFactory.loadDexContainer(new File(args[0]), new Opcodes(28, -1));
        if (container.getDexEntryNames().size() != 1) throw new IllegalStateException("expected one DEX");
        String entry = (String) container.getDexEntryNames().get(0);
        BaksmaliOptions options = new BaksmaliOptions();
        options.localsDirective = true;
        options.sequentialLabels = true;
        options.debugInfo = true;
        Baksmali.disassembleDexFile(container.getEntry(entry).getDexFile(), new File(args[1]), 1, options);
        System.out.println("disassembled=" + entry);
    }
}
