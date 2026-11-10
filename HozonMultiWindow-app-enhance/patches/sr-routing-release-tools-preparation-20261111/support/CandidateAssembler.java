import java.io.File;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.stream.Stream;
import brut.androlib.mod.SmaliMod;
import com.android.tools.smali.dexlib2.Opcodes;
import com.android.tools.smali.dexlib2.writer.builder.DexBuilder;
import com.android.tools.smali.dexlib2.writer.io.FileDataStore;

/** Uses the same APKtool assembly implementation; no APK, manifest, resources or signing. */
public final class CandidateAssembler {
    public static void main(String[] args) throws Exception {
        if (args.length != 2) throw new IllegalArgumentException("source-directory output.dex");
        DexBuilder builder = new DexBuilder(new Opcodes(28, -1));
        Path[] files;
        try (Stream<Path> stream = Files.walk(Paths.get(args[0]))) {
            files = stream.filter(p -> p.toString().endsWith(".smali")).sorted().toArray(Path[]::new);
        }
        if (files.length == 0) throw new IllegalStateException("No smali inputs");
        for (Path file : files) {
            if (!SmaliMod.assembleSmaliFile(file.toFile(), builder, 28))
                throw new IllegalStateException("Assembly failed: " + file);
        }
        builder.writeTo(new FileDataStore(new File(args[1])));
        System.out.println("assembled=" + files.length);
    }
}
