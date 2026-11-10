import java.io.File;
import brut.androlib.src.SmaliBuilder;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.stream.Collectors;
import com.android.tools.smali.dexlib2.Opcodes;
import com.android.tools.smali.dexlib2.writer.builder.DexBuilder;
import com.android.tools.smali.dexlib2.writer.io.FileDataStore;
public class Assemble { public static void main(String[] args) throws Exception {
  File root = new File(args[0]);
  SmaliBuilder assembler = new SmaliBuilder(root, 28);
  DexBuilder dex = new DexBuilder(new Opcodes(28, -1));
  List<Path> paths;
  try (java.util.stream.Stream<Path> stream = Files.walk(root.toPath())) {
    paths = stream.filter(p -> p.toString().endsWith(".smali")).sorted().collect(Collectors.toList());
  }
  for (Path path : paths) assembler.buildFile(root.toPath().relativize(path).toString().replace(File.separatorChar, '/'), dex);
  FileDataStore out = new FileDataStore(new File(args[1]));
  try { dex.writeTo(out); } finally { out.raf.close(); }
  System.out.println("assembled_sources=" + paths.size());
} }
