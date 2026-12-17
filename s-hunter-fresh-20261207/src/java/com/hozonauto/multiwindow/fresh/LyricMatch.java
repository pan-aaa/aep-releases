package com.hozonauto.multiwindow.fresh;

import java.util.Arrays;
import java.util.HashSet;
import java.util.Locale;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

final class LyricMatch {
    static final int MIN_SCORE = 100;
    static final int VERSION = -1000, TITLE = -1001;
    static final int EMPTY = 1, PLAIN = 2, TITLE_CONFLICT = 3, VERSION_CONFLICT = 4, ARTIST_CONFLICT = 5, SIZE = 6;
    static final Pattern TIME = Pattern.compile("\\[(\\d{1,3}):(\\d{1,2})(?:[.:](\\d{1,3}))?\\]");
    private static final Pattern WORD = Pattern.compile("</?\\d{1,3}:\\d{1,2}(?:[.:]\\d{1,3})?>");
    private static final Pattern HEADER = Pattern.compile("(?im)^\\s*\\[(ti|ar)\\s*:\\s*([^\\]\\r\\n]*)\\]");
    private static final Pattern EMPTY_HEADER = Pattern.compile("(?im)^[ \\t]*\\[(?:ti|ar|al|length)[ \\t]*:[ \\t]*\\][ \\t]*$");
    private static final Pattern SEPARATORS = Pattern.compile("[\\s\\p{P}]+");
    private static final String[] TAGS = {"伴奏", "翻唱", "升调", "降调", "remix", "dj", "sped", "slowed", "ktv"};
    private static final Set<String> PROMPTS = new HashSet<String>(Arrays.asList("暂无歌词", "暂时没有歌词", "暂无歌词请欣赏",
            "纯音乐", "纯音乐请欣赏", "此歌曲为没有填词的纯音乐请您欣赏", "instrumental", "nolyric", "nolyrics",
            "zanwugeci", "meiyougeci", "gecijiazai", "gecisousuozhong", "lyricsnotavailable", "undefined", "null",
            "歌词加载中", "正在加载歌词", "没有歌词", "查无歌词"));
    final String title, artist;
    final long duration;
    private final String expectedTitle, expectedArtist;
    private final int tags;

    LyricMatch(String title, String artist, long duration) {
        this.title = title;
        this.artist = artist;
        this.duration = duration;
        expectedTitle = normalize(title);
        expectedArtist = normalize(artist);
        tags = versions(title);
    }

    private static String normalize(String text) {
        return SEPARATORS.matcher(text.toLowerCase(Locale.ROOT)).replaceAll("").trim();
    }

    private static int versions(String text) {
        String lower = text.toLowerCase(Locale.ROOT);
        int mask = lower.contains("live") || lower.contains("现场") ? 1 : 0;
        for (String tag : TAGS) mask = mask * 2 + (lower.contains(tag) ? 1 : 0);
        return mask;
    }

    private static boolean related(String left, String right) {
        return left.contains(right) || right.contains(left);
    }

    int score(String name, String singer, long millis) {
        if (tags != versions(name)) return VERSION;
        String actual = normalize(name);
        if (expectedTitle.isEmpty() || actual.isEmpty()) return TITLE;
        int value = expectedTitle.equals(actual) ? 100 : related(expectedTitle, actual) ? 55 : -80;
        String other = normalize(singer);
        if (!expectedArtist.isEmpty() && !other.isEmpty()) {
            value += expectedArtist.equals(other) ? 70 : related(expectedArtist, other) ? 45 : -45;
        }
        if (duration > 0 && millis > 0) {
            long delta = Math.abs(duration - millis);
            value += delta <= 2000 ? 35 : delta <= 5000 ? 25 : delta <= 15000 ? 5 : -20;
        }
        return value;
    }

    static String clean(String raw) {
        return EMPTY_HEADER.matcher(raw.replace("\r\n", "\n").replace('\r', '\n').trim().replaceFirst("^\uFEFF", "")).replaceAll("").trim();
    }

    static String content(String line) {
        String text = WORD.matcher(TIME.matcher(line).replaceAll("")).replaceAll("").trim();
        String normalized = normalize(text);
        return normalized.isEmpty() || PROMPTS.contains(normalized) ? "" : text;
    }

    static boolean timed(String raw) {
        if (raw == null || raw.length() > 65536) return false;
        String[] lines = clean(raw).split("\n", 4097);
        for (int index = 0; index < Math.min(lines.length, 4096); index++) {
            String line = lines[index].trim();
            if (TIME.matcher(line).lookingAt() && !content(line).isEmpty()) return true;
        }
        return false;
    }

    int conflicts(String text) {
        Matcher headers = HEADER.matcher(text);
        while (headers.find()) {
            String label = headers.group(2).trim();
            if (label.isEmpty()) continue;
            String actual = normalize(label);
            if ("ti".equalsIgnoreCase(headers.group(1))) {
                if (actual.isEmpty() || !related(expectedTitle, actual)) return TITLE_CONFLICT;
                int version = versions(label);
                if (version != 0 && version != tags) return VERSION_CONFLICT;
            } else if (!expectedArtist.isEmpty() && !actual.isEmpty() && !related(expectedArtist, actual)) {
                return ARTIST_CONFLICT;
            }
        }
        return 0;
    }

    int rejection(String raw) {
        if (raw == null || raw.trim().isEmpty()) return EMPTY;
        if (raw.length() > 65536) return SIZE;
        if (!timed(raw)) return PLAIN;
        return conflicts(clean(raw));
    }
}
