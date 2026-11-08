import java.io.File;
import brut.androlib.ApkBuilder;
import brut.androlib.Config;
import brut.androlib.meta.ApkInfo;
import brut.directory.ExtFile;

/** Resource-only link using the exact release apktool; never assembles or signs an APK. */
public final class ResourcePreview {
    public static void main(String[] args) throws Exception {
        if (args.length != 3) throw new IllegalArgumentException("resource-input output framework");
        Config config = new Config();
        config.mForced = true;
        config.setFrameworkDirectory(args[2]);
        try (ExtFile input = new ExtFile(args[0])) {
            if (!new File(input, "build").mkdirs()) throw new IllegalStateException("Resource cache already exists");
            ApkBuilder builder = new ApkBuilder(input, config);
            builder.mApkInfo = ApkInfo.load(input);
            builder.mMinSdkVersion = 28;
            File output = new File(args[1]);
            if (!output.mkdirs()) throw new IllegalStateException("Output already exists");
            builder.buildResources(output, new File(input, "AndroidManifest.xml"));
            if (!new File(output, "resources.arsc").isFile()) throw new IllegalStateException("Resource link absent");
        }
    }
}
