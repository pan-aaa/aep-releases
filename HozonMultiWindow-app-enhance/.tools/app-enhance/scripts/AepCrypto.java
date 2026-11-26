import java.io.*;
import java.nio.ByteBuffer;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.nio.file.attribute.PosixFilePermissions;
import java.security.*;
import java.security.interfaces.*;
import java.security.spec.*;
import java.util.Arrays;
import java.util.Base64;
import javax.crypto.Cipher;
import javax.crypto.spec.*;

/** AEP JCA 后端。内容密钥只经标准输入/输出传递，不写文件或命令参数。 */
public final class AepCrypto {
    private static final int CHUNK = 1024 * 1024;
    private static byte[] domain(String name) { return (name + "\0").getBytes(StandardCharsets.US_ASCII); }
    private static byte[] concat(byte[]... values) throws IOException {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        for (byte[] value : values) out.write(value);
        return out.toByteArray();
    }
    private static byte[] secretInput() throws IOException {
        byte[] key = System.in.readNBytes(32);
        if (key.length != 32 || System.in.read() != -1) throw new IOException("内容密钥长度无效");
        return key;
    }
    private static byte[] pem(Path path, String type) throws IOException {
        String text = Files.readString(path, StandardCharsets.US_ASCII).trim();
        String begin = "-----BEGIN " + type + "-----", end = "-----END " + type + "-----";
        if (!text.startsWith(begin) || !text.endsWith(end)) throw new IOException("PEM 密钥类型无效");
        return Base64.getDecoder().decode(text.substring(begin.length(), text.length() - end.length()).replaceAll("\\s", ""));
    }
    private static void writePem(Path path, String type, byte[] der, boolean secret) throws IOException {
        Files.createDirectories(path.toAbsolutePath().getParent());
        String text = "-----BEGIN " + type + "-----\n" + Base64.getMimeEncoder(64, new byte[]{'\n'}).encodeToString(der)
                + "\n-----END " + type + "-----\n";
        // 私钥独占创建时即限制权限，不能先写为公开文件再 chmod。
        if (secret && FileSystems.getDefault().supportedFileAttributeViews().contains("posix")) {
            Files.createFile(path, PosixFilePermissions.asFileAttribute(PosixFilePermissions.fromString("rw-------")));
            Files.writeString(path, text, StandardCharsets.US_ASCII);
        } else Files.writeString(path, text, StandardCharsets.US_ASCII, StandardOpenOption.CREATE_NEW);
    }
    private static PublicKey publicKey(Path path, String algorithm) throws Exception {
        return KeyFactory.getInstance(algorithm).generatePublic(new X509EncodedKeySpec(pem(path, "PUBLIC KEY")));
    }
    private static PrivateKey privateKey(Path path, String algorithm) throws Exception {
        return KeyFactory.getInstance(algorithm).generatePrivate(new PKCS8EncodedKeySpec(pem(path, "PRIVATE KEY")));
    }
    private static void p256(Key key) throws Exception {
        if (!(key instanceof ECKey)) throw new GeneralSecurityException("作者密钥必须为 EC");
        AlgorithmParameters parameters = AlgorithmParameters.getInstance("EC");
        parameters.init(new ECGenParameterSpec("secp256r1"));
        ECParameterSpec expected = parameters.getParameterSpec(ECParameterSpec.class), actual = ((ECKey) key).getParams();
        if (!expected.getCurve().equals(actual.getCurve()) || !expected.getGenerator().equals(actual.getGenerator())
                || !expected.getOrder().equals(actual.getOrder()) || expected.getCofactor() != actual.getCofactor())
            throw new GeneralSecurityException("作者密钥必须为 P-256");
    }
    private static void rsa3072(Key key) throws Exception {
        if (!(key instanceof RSAKey) || ((RSAKey) key).getModulus().bitLength() != 3072)
            throw new GeneralSecurityException("平台密钥必须为 RSA-3072");
    }
    private static void generate(String kind, Path priv, Path pub) throws Exception {
        if (Files.exists(priv) || Files.exists(pub)) throw new IOException("密钥文件已存在，不覆盖");
        if (!"author".equals(kind)) throw new IllegalArgumentException("仅支持生成作者凭据");
        KeyPairGenerator generator = KeyPairGenerator.getInstance("EC");
        generator.initialize(new ECGenParameterSpec("secp256r1"));
        KeyPair pair = generator.generateKeyPair();
        writePem(priv, "PRIVATE KEY", pair.getPrivate().getEncoded(), true);
        writePem(pub, "PUBLIC KEY", pair.getPublic().getEncoded(), false);
    }
    private static void sign(Path keyPath, Path message, Path output) throws Exception {
        PrivateKey key = privateKey(keyPath, "EC"); p256(key);
        Signature signer = Signature.getInstance("SHA256withECDSA");
        signer.initSign(key); signer.update(Files.readAllBytes(message));
        Files.write(output, signer.sign(), StandardOpenOption.CREATE_NEW);
    }
    private static void verify(Path keyPath, Path message, Path signature) throws Exception {
        PublicKey key = publicKey(keyPath, "EC"); p256(key);
        Signature verifier = Signature.getInstance("SHA256withECDSA");
        verifier.initVerify(key); verifier.update(Files.readAllBytes(message));
        if (!verifier.verify(Files.readAllBytes(signature))) throw new SignatureException("作者签名无效");
    }
    private static void envelope(boolean wrap, Path keyPath, Path context, Path wrapped) throws Exception {
        Key key = wrap ? publicKey(keyPath, "RSA") : privateKey(keyPath, "RSA"); rsa3072(key);
        byte[] hash = MessageDigest.getInstance("SHA-256").digest(Files.readAllBytes(context));
        Cipher cipher = Cipher.getInstance("RSA/ECB/OAEPPadding");
        // JCA 默认 MGF1 常为 SHA-1；协议明确指定 SHA-256 和非空 label。
        cipher.init(wrap ? Cipher.ENCRYPT_MODE : Cipher.DECRYPT_MODE, key,
                new OAEPParameterSpec("SHA-256", "MGF1", MGF1ParameterSpec.SHA256,
                        new PSource.PSpecified(concat(domain("NETAMADE-AEP2-CONTENT-KEY"), hash))));
        byte[] value = wrap ? secretInput() : Files.readAllBytes(wrapped);
        try {
            byte[] result = cipher.doFinal(value);
            if (result.length != (wrap ? 384 : 32)) throw new GeneralSecurityException("密钥信封长度无效");
            System.out.write(result); Arrays.fill(result, (byte) 0);
        } finally { Arrays.fill(value, (byte) 0); }
    }
    private static void chunks(boolean encrypt, byte[] prefix, Path context, Path source,
                               long offset, long length, Path output) throws Exception {
        if (prefix.length != 8 || length <= 0) throw new IOException("分块参数无效");
        byte[] key = secretInput(), hash = MessageDigest.getInstance("SHA-256").digest(Files.readAllBytes(context));
        try (RandomAccessFile input = new RandomAccessFile(source.toFile(), "r");
             OutputStream out = new BufferedOutputStream(Files.newOutputStream(output,
                     encrypt ? StandardOpenOption.APPEND : StandardOpenOption.CREATE_NEW))) {
            input.seek(offset); long remaining = length; int index = 0;
            while (remaining > 0) {
                int size = (int) Math.min(CHUNK, remaining);
                byte[] value = new byte[size + (encrypt ? 0 : 16)]; input.readFully(value);
                byte[] nonce = concat(prefix, ByteBuffer.allocate(4).putInt(index).array());
                byte[] aad = concat(domain("NETAMADE-AEP2-CHUNK"), hash, ByteBuffer.allocate(8).putInt(index).putInt(size).array());
                Cipher cipher = Cipher.getInstance("AES/GCM/NoPadding");
                cipher.init(encrypt ? Cipher.ENCRYPT_MODE : Cipher.DECRYPT_MODE,
                        new SecretKeySpec(key, "AES"), new GCMParameterSpec(128, nonce));
                cipher.updateAAD(aad); out.write(cipher.doFinal(value)); remaining -= size; index++;
            }
            if (input.read() != -1) throw new IOException("载荷存在尾随数据");
        } finally { Arrays.fill(key, (byte) 0); }
    }
    private static byte[] hex(String value) { return java.util.HexFormat.of().parseHex(value); }
    public static void main(String[] args) {
        try {
            switch (args[0]) {
                case "generate": generate(args[1], Path.of(args[2]), Path.of(args[3])); break;
                case "public": {
                    PublicKey key = publicKey(Path.of(args[2]), args[1]);
                    if ("EC".equals(args[1])) p256(key); else rsa3072(key);
                    if (!Arrays.equals(key.getEncoded(), pem(Path.of(args[2]), "PUBLIC KEY")))
                        throw new GeneralSecurityException("SPKI 编码不规范");
                    System.out.write(key.getEncoded()); break;
                }
                case "sign": sign(Path.of(args[1]), Path.of(args[2]), Path.of(args[3])); break;
                case "verify": verify(Path.of(args[1]), Path.of(args[2]), Path.of(args[3])); break;
                case "wrap": envelope(true, Path.of(args[1]), Path.of(args[2]), null); break;
                case "unwrap": envelope(false, Path.of(args[1]), Path.of(args[2]), Path.of(args[3])); break;
                case "encrypt-chunks": case "decrypt-chunks":
                    chunks("encrypt-chunks".equals(args[0]), hex(args[1]), Path.of(args[2]), Path.of(args[3]),
                            Long.parseLong(args[4]), Long.parseLong(args[5]), Path.of(args[6])); break;
                default: throw new IllegalArgumentException("未知密码学操作");
            }
        } catch (Exception error) {
            // 不打印调用参数、栈或密钥内容，Python 层提供操作阶段。
            System.err.println("AEP 密码学操作失败：" + error.getClass().getSimpleName()); System.exit(1);
        }
    }
}
