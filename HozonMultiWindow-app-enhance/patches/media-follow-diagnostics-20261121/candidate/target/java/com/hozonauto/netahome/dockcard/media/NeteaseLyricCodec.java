package com.hozonauto.netahome.dockcard.media;

import java.io.IOException;
import java.math.BigInteger;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.security.GeneralSecurityException;
import java.security.SecureRandom;
import java.util.Base64;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import javax.crypto.Cipher;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;

/** Anonymous fixed-protocol WeAPI lyric form and bounded real-timestamp YRC conversion. JDK only. */
public final class NeteaseLyricCodec {
    private static final String NONCE = "0CoJUm6Qyw8W8jud", IV = "0102030405060708";
    private static final String ALPHABET = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    private static final BigInteger EXPONENT = new BigInteger("010001", 16);
    private static final BigInteger MODULUS = new BigInteger(
            "00e0b509f6259df8642dbc35662901477df22677ec152b5ff68ace615bb7b725152b3ab17a876aea8a5aa76d2e417629ec4ee341f56135fccf695280104e0312ecbda92557c93870114af6c9d05c4f7f0c3685b7a46bee255932575cce10b424d813cfe4875d3e82047b97ddef52741d546b8e289dc6935b3ece0462db0a22b8e7", 16);
    private static final SecureRandom RANDOM = new SecureRandom();
    private static final int MAX_CHARS = 65536, MAX_LINES = 1024, MAX_LINE_CHARS = 1024;
    private static final long MAX_LRC_TIME_MS = 59999999L;
    private static final Pattern YRC_LINE = Pattern.compile("^\\[(\\d{1,10}),(\\d{1,10})\\](.*)$");
    private static final Pattern YRC_WORD = Pattern.compile(
            "(?:\\[(\\d{1,10}),(\\d{1,10})\\])?\\((\\d{1,10}),(\\d{1,10})(?:,(\\d{1,10}))?\\)([^\\(\\[]*)");

    private NeteaseLyricCodec() {}

    /** Returns application/x-www-form-urlencoded data for the same strictly selected positive catalog id. */
    public static String form(long id) throws IOException {
        if (id <= 0) throw new IOException("lyric_id");
        String payload = "{\"csrf_token\":\"\",\"id\":\"" + id
                + "\",\"lv\":-1,\"tv\":-1,\"rv\":-1,\"yv\":-1}";
        StringBuilder key = new StringBuilder(16);
        for (int i = 0; i < 16; i++) key.append(ALPHABET.charAt(RANDOM.nextInt(ALPHABET.length())));
        String secret = key.toString();
        try {
            String first = aes(payload, NONCE);
            String params = aes(first, secret);
            byte[] reversed = new StringBuilder(secret).reverse().toString().getBytes(StandardCharsets.UTF_8);
            String encryptedKey = new BigInteger(1, reversed).modPow(EXPONENT, MODULUS).toString(16);
            StringBuilder paddedKey = new StringBuilder(256);
            for (int i = encryptedKey.length(); i < 256; i++) paddedKey.append('0');
            paddedKey.append(encryptedKey);
            return "params=" + URLEncoder.encode(params, "UTF-8") + "&encSecKey=" + paddedKey;
        } catch (GeneralSecurityException unavailable) { throw new IOException("lyric_codec"); }
    }

    private static String aes(String text, String key) throws GeneralSecurityException {
        Cipher cipher = Cipher.getInstance("AES/CBC/PKCS5Padding");
        cipher.init(Cipher.ENCRYPT_MODE, new SecretKeySpec(key.getBytes(StandardCharsets.UTF_8), "AES"),
                new IvParameterSpec(IV.getBytes(StandardCharsets.UTF_8)));
        return Base64.getEncoder().encodeToString(cipher.doFinal(text.getBytes(StandardCharsets.UTF_8)));
    }

    /** Only actual YRC line starts become LRC timestamps; word starts/durations never create a timeline. */
    public static String yrcToLrc(String raw) {
        if (raw == null || raw.isEmpty() || raw.length() > MAX_CHARS) return null;
        String[] lines = raw.split("\\r?\\n", -1);
        if (lines.length > MAX_LINES) return null;
        StringBuilder output = new StringBuilder();
        int rows = 0;
        for (String source : lines) {
            Matcher line = YRC_LINE.matcher(source.trim());
            if (!line.matches()) continue; // Ignore JSON credit rows and non-YRC metadata, never display them.
            long start = number(line.group(1)), duration = number(line.group(2));
            if (start < 0 || start > MAX_LRC_TIME_MS || duration < 0) return null;
            String content = line.group(3);
            Matcher words = YRC_WORD.matcher(content);
            StringBuilder text = new StringBuilder();
            int end = 0, count = 0;
            while (words.find()) {
                if (words.start() != end || ++count > MAX_LINE_CHARS) return null;
                for (int group = 1; group <= 5; group++)
                    if (words.group(group) != null && number(words.group(group)) < 0) return null;
                text.append(words.group(6));
                if (text.length() > MAX_LINE_CHARS) return null;
                end = words.end();
            }
            if (count == 0) {
                if (content.indexOf('(') >= 0 || content.indexOf('[') >= 0 || content.length() > MAX_LINE_CHARS) return null;
                text.append(content);
            } else if (end != content.length()) return null;
            if (++rows > MAX_LINES) return null;
            if (output.length() > 0) output.append('\n');
            output.append(String.format(Locale.ROOT, "[%02d:%02d.%03d]", start / 60000L,
                    start % 60000L / 1000L, start % 1000L)).append(text);
            if (output.length() > MAX_CHARS) return null;
        }
        return rows == 0 ? null : output.toString();
    }

    private static long number(String value) {
        try { long parsed = Long.parseLong(value); return parsed <= Integer.MAX_VALUE ? parsed : -1; }
        catch (NumberFormatException malformed) { return -1; }
    }
}
