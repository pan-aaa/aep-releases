import com.hozonauto.multiwindow.roadtest.TrafficSignals;
import com.hozonauto.multiwindow.fresh.Junction;
import java.util.Arrays;

public final class SignalReplay {
    private static final long WALL = 1765680000000L;
    private static final String FRAME = "[{\"dir\":3,\"status\":0,\"countdown\":25},{\"dir\":0,\"status\":0,\"countdown\":18},{\"dir\":1,\"status\":1,\"countdown\":12}]";
    private final TrafficSignals sedan = new TrafficSignals();
    private final Junction wagon = new Junction();
    private int checks;

    private void car(int direction, int color, long now) {
        sedan.vehicle(direction, color, now);
        wagon.detect(direction, color, now);
    }

    private void map(String json, int count, boolean clear, boolean navigation, double longitude, long sent, long now, boolean accepted) {
        boolean left = sedan.receive(json, count, clear, navigation, longitude, 30, WALL + sent, WALL + now, now);
        boolean right = wagon.publish(WALL + sent, WALL + now, now, navigation, longitude, 30, clear, count, json);
        if (left != accepted || right != accepted) throw new AssertionError("frame " + now + " L=" + left + " S=" + right);
        checks++;
    }

    private void expect(long now, int mode, boolean seconds, int... expected) {
        expectSources(now, mode, seconds, expected, expected);
    }

    private void expectSources(long now, int mode, boolean seconds, int[] legacy, int... expected) {
        int[] left = sedan.display(mode, seconds, now);
        int[] right = wagon.read(now, mode, seconds);
        if (!Arrays.equals(left, expected) || !Arrays.equals(right, legacy))
            throw new AssertionError("time=" + now + " mode=" + mode + " expected=" + Arrays.toString(expected)
                    + " L=" + Arrays.toString(left) + " S=" + Arrays.toString(right));
        checks++;
    }

    private int initialClear(boolean explicit) {
        car(1, 1, 1);
        map(explicit ? null : "[]", explicit ? -1 : 0, explicit, false, 0, 2, 2, true);
        expect(2, 0, true, 0, 0, -1, 0);
        map("[", 1, false, false, 110, 3, 3, false);
        expect(3, 1, true, 0, 0, -1, 0);
        map(FRAME, 3, false, false, 110, 4, 4, true);
        expectSources(4, 0, true, new int[]{1018, 3012, 0, 1025}, 1018, 3012, -1, 1025);
        expectSources(4, 1, true, new int[]{1018, 3012, 0, 1025}, 1018, 3012, -1, 1025);
        expect(4, 3, true, 0, 0, -1, 0);
        car(1, 3, 5);
        expect(5, 0, true, 1018, 3012, -3, 1025);
        return checks;
    }

    private void play() {
        checks += new SignalReplay().malformedFrames();
        checks += new SignalReplay().initialClear(true);
        checks += new SignalReplay().initialClear(false);
        car(1, 1, 10);
        car(3, 3, 20);
        map(FRAME, 3, false, false, 110, 30, 30, true);
        expect(30, 0, true, 1018, 3012, -1, 1025);
        expect(30, 1, true, 1018, 3012, -1, -3);
        expect(30, 2, true, 1018, 3012, 0, 1025);
        expect(30, 3, true, 0, 0, -1, -3);
        expect(30, 0, false, 1000, 3000, -1, 1000);
        car(3, 1, 31);
        expect(31, 1, true, 1018, 3012, -1, -1);
        car(1, 0, 32);
        expect(32, 0, true, 1018, 3012, 0, 1025);
        map("[]", 0, false, false, 110, 40, 40, true);
        expect(40, 0, true, 0, 0, 0, -1);
        map(FRAME, 3, false, false, 110, 35, 41, false);
        map(FRAME, 3, false, true, 111, 50, 50, true);
        expectSources(50, 1, true, new int[]{1018, 3012, 0, 1025}, 1018, 3012, 0, -1);
        expect(50, 3, true, 0, 0, 0, -1);
        car(2, 2, 55);
        map("[{\"dir\":0,\"status\":3,\"countdown\":-1,\"curEndTime\":0}]", 1, false, true, 111, 60, 60, true);
        expectSources(60, 0, true, new int[]{2000, -2, 0, 0}, 2000, -2, 0, -1);
        map("broken", 5, true, true, 111, 65, 65, true);
        expectSources(65, 0, true, new int[]{0, -2, 0, 0}, 0, -2, 0, -1);
        map("[{\"dir\":2,\"status\":0,\"countdown\":2,\"curEndTime\":1765680002070}]", 1, false, true, 112, 70, 70, true);
        expectSources(70, 0, true, new int[]{0, 0, 1002, 0}, 0, -2, 1002, -1);
        expectSources(1070, 0, true, new int[]{0, 0, 1001, 0}, 0, -2, 1001, -1);
        expectSources(2070, 0, true, new int[]{0, 0, 0, 0}, 0, -2, 0, -1);
        long tick = 3000;
        for (int value : new int[]{1, 9, 10, 99, 100, 999, 0, -1, 1000}) {
            tick++;
            map("[{\"dir\":0,\"status\":0,\"countdown\":" + value + "}]", 1, false, true, 112, tick, tick, true);
            int light = 1000 + (value > 0 && value < 1000 ? value : 0);
            expectSources(tick, 0, true, new int[]{light, 0, 0, 0}, light, -2, 0, -1);
        }
        map("[{\"dir\":1,\"status\":1}]", 1, false, true, 112, 4000, 4000, true);
        map("[", 1, false, true, 112, 4010, 4010, false);
        map(FRAME, 2, false, true, 112, 4100, 4100, false);
        map("[{\"dir\":0,\"status\":2}]", 1, false, true, 112, 4200, 4200, false);
        map("[{\"dir\":9,\"status\":1}]", 1, false, true, 112, 4300, 4300, false);
        map(FRAME, 3, false, true, 112, 100, 8000, false);
        expectSources(8999, 0, true, new int[]{0, 3000, 0, 0}, 0, 3000, 0, -1);
        expectSources(9000, 0, true, new int[]{0, 0, 0, 0}, 0, -2, 0, -1);
        car(1, 2, 9010);
        map("[]", 0, true, true, 112, 9011, 9011, true);
        expectSources(9011, 0, true, new int[]{0, 0, -2, 0}, 0, -2, -2, -1);
        map(FRAME, 3, false, true, 112, 9012, 9012, true);
        expectSources(9012, 0, true, new int[]{1018, 3012, 0, 1025}, 1018, 3012, -2, 1025);
        car(1, 1, 9013);
        car(3, 3, 9014);
        expect(9014, 0, true, 1018, 3012, -1, 1025);
        expectSources(9014, 1, true, new int[]{1018, 3012, -1, -3}, 1018, -2, -1, -3);
        map("[{\"dir\":0,\"status\":1},{\"dir\":0,\"status\":3}]", 2, false, true, 112, 9015, 9015, false);
        map("[{\"dir\":2,\"status\":\"0\"}]", 1, false, true, 112, 9016, 9016, false);
        map("[{\"dir\":2,\"status\":0}]garbage", 1, false, true, 112, 9017, 9017, false);
        expectSources(14012, 0, true, new int[]{0, 0, -1, -3}, 0, -2, -1, -3);
        expectSources(14014, 0, true, new int[]{0, 0, 0, 0}, 0, -2, -1, -3);
        String staggered = "[{\"dir\":1,\"status\":1,\"countdown\":2,\"curEndTime\":1765680016200},"
                + "{\"dir\":2,\"status\":0,\"countdown\":10,\"curEndTime\":1765680024900},"
                + "{\"dir\":3,\"status\":3,\"countdown\":-1,\"curEndTime\":1765680015600}]";
        map(staggered, 3, false, true, 112, 15000, 15075, true);
        expect(15199, 0, true, 0, 3002, 1010, 2000);
        expect(15200, 0, true, 0, 3001, 1010, 2000);
        expectSources(15600, 0, true, new int[]{0, 3001, 1010, 0}, 0, 3001, 1010, -3);
        expectSources(15900, 0, true, new int[]{0, 3001, 1009, 0}, 0, 3001, 1009, -3);
        expectSources(16200, 0, true, new int[]{0, 0, 1009, 0}, 0, -2, 1009, -3);
        expectSources(19999, 0, true, new int[]{0, 0, 1005, 0}, 0, -2, 1005, -3);
        expectSources(20000, 0, true, new int[]{0, 0, 0, 0}, 0, -2, -1, -3);
        map("[{\"dir\":1,\"status\":0,\"countdown\":18,\"curEndTime\":1765680021600}]", 1, false, true, 112, 21000, 21000, true);
        expectSources(21000, 0, true, new int[]{0, 1000, 0, 0}, 0, 1000, -1, -3);
        expectSources(21600, 0, true, new int[]{0, 0, 0, 0}, 0, -2, -1, -3);
        map("[{\"dir\":3,\"status\":1,\"countdown\":3,\"curEndTime\":1765680024500}]", 1, false, true, 112, 22000, 23550, true);
        expectSources(23550, 0, true, new int[]{0, 0, 0, 3001}, 0, -2, -1, 3001);
        expectSources(23550, 0, false, new int[]{0, 0, 0, 3000}, 0, -2, -1, 3000);
        expectSources(24500, 0, true, new int[]{0, 0, 0, 0}, 0, -2, -1, -3);
        map(FRAME, 3, false, true, 112, 25000, 25000, true);
        car(1, 3, 25000);
        map(null, -1, true, true, 112, 25000, 25001, true);
        expectSources(25001, 0, true, new int[]{0, 0, -3, 0}, 0, -2, -3, -3);
        map(FRAME, 3, false, true, 112, 25000, 25002, false);
        map(FRAME, 3, false, true, 112, 25003, 25003, true);
        map("[]", 0, false, true, 112, 25003, 25004, true);
        expectSources(25004, 0, true, new int[]{0, 0, 0, 0}, 0, -2, -3, -3);
        map(FRAME, 3, false, true, 112, 25100, 25100, true);
        car(1, 1, 28000);
        expectSources(30100, 0, true, new int[]{0, 0, -1, 0}, 0, -2, -1, -3);
        map(FRAME, 3, false, true, 112, 30300, 30300, true);
        expectSources(30300, 0, true, new int[]{1018, 3012, 0, 1025}, 1018, 3012, -1, 1025);
        expectSources(30300, 3, true, new int[]{0, 0, -1, 0}, 0, -2, -1, -3);
        car(1, 3, 30301);
        expect(30301, 0, true, 1018, 3012, -3, 1025);
        System.out.println("L shared + S independent: " + checks + " frame/display checks passed per implementation");
        int dimensions = 0;
        for (int side : new int[]{54, 72}) {
            int gap = side == 54 ? 3 : 4;
            int pair = side == 54 ? 43 : 56;
            for (boolean turn : new boolean[]{false, true}) {
                for (int mask = 0; mask < 16; mask++) {
                    for (int digits : new int[]{pair, pair * 3 / 2}) {
                        int[] text = new int[4];
                        for (int slot = 0; slot < 4; slot++) if ((mask & (1 << slot)) != 0) text[slot] = digits;
                        for (boolean below : new boolean[]{false, true}) {
                            int original = side == 54 ? 174 : 232;
                            int expected = original + (turn ? side + gap : 0)
                                    + Integer.bitCount(mask & (turn ? 15 : 14)) * (below ? Math.max(0, digits - side) : digits);
                            int left = TrafficSignals.span(side, gap, turn, text, below);
                            int right = Junction.measure(turn ? 0 : 1, side, gap, text, below);
                            if (left != expected || right != expected) throw new AssertionError("occupied width " + expected);
                            dimensions++;
                        }
                    }
                }
            }
        }
        System.out.println(dimensions + " measured-width scenarios passed per implementation");
    }

    private int malformedFrames() {
        map("[ { \"dir\" : 2, \"status\" : 0, \"countdown\" : 9 } ]", 1, false, false, 110, 10, 10, true);
        String[] malformed = {
            "[{dir:2,status:1,countdown:50}]",
            "[{'dir':2,'status':1}]",
            "[{\"dir\":2,\"status\":1,}]",
            "[{\"dir\":2,\"status\":1},]",
            "[{\"dir\":2,\"status\":1,\"status\":0}]",
            "[{\"dir\":2,\"status\":1,\"countdown\":\"50\"}]",
            "[{\"dir\":2,\"status\":1,\"countdown\":5.5}]",
            "[{\"dir\":2,\"status\":1,\"countdown\":01}]",
            "[{\"dir\":2,\"status\":1}]\u0000extra"
        };
        long now = 4900;
        for (String payload : malformed) {
            now++;
            map(payload, 1, false, false, 110, now, now, false);
            expect(now, 0, true, 0, 0, 1005, 0);
        }
        expect(5010, 0, true, 0, 0, 0, 0);
        map(FRAME, 3, false, false, 110, 5011, 5011, true);
        expect(5011, 0, true, 1018, 3012, 0, 1025);
        return checks;
    }

    public static void main(String[] args) { new SignalReplay().play(); }
}
