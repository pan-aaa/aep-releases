package com.hozonauto.multiwindow.roadtest;

import android.car.hardware.CarPropertyValue;
import android.content.Context;
import android.os.SystemClock;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import com.hozonauto.commonbase.carservice.connect.CarServiceConnection;
import java.util.Arrays;
import java.util.concurrent.ConcurrentLinkedQueue;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.json.JSONObject;
import org.json.JSONArray;

public final class VehiclePropertyReplay {
    private static int checks;
    private static final long WALL = 1765680000000L;

    private static void check(boolean condition, String message) {
        checks++;
        if (!condition) throw new AssertionError(message);
    }

    private static void expect(TrafficSignals signals, long now, int mode, int... expected) {
        int[] actual = signals.display(mode, true, now);
        check(Arrays.equals(actual, expected), "time=" + now + " mode=" + mode
                + " expected=" + Arrays.toString(expected) + " actual=" + Arrays.toString(actual));
    }

    private static void frame(TrafficSignals signals, long now, double longitude, boolean navigating, String json, int count) {
        check(signals.receive(json, count, false, navigating, longitude, 30, WALL + now, WALL + now, now), "map accepted");
    }

    private static void policy() {
        TrafficSignals signals = new TrafficSignals();
        signals.vehicle(3, 3, 1000);
        expect(signals, 6000, 0, 0, 0, 0, -3);
        expect(signals, 600000, 3, 0, 0, 0, -3);
        check(signals.delay(1000) == 0, "vehicle property must not schedule an expiry");
        signals.vehicle(2, 1, 600001);
        signals.vehicle(1, 2, 600001);
        String map = "[{\"dir\":3,\"status\":0,\"countdown\":10}]";
        frame(signals, 600002, 110, false, map, 1);
        expect(signals, 600002, 0, 0, -1, -2, 1010);
        expect(signals, 600002, 1, 0, -1, -2, -3);
        expect(signals, 600002, 2, 0, 0, 0, 1010);
        expect(signals, 600002, 3, 0, -1, -2, -3);
        frame(signals, 600003, 111, true, map, 1);
        expect(signals, 600003, 1, 0, -1, -2, -3);
        frame(signals, 600004, 111, true, "[]", 0);
        expect(signals, 600004, 0, 0, -1, -2, -3);
        frame(signals, 600005, 111, true, map, 1);
        expect(signals, 605005, 0, 0, -1, -2, -3);
        frame(signals, 605006, 111, true, map, 1);
        expect(signals, 605006, 1, 0, -1, -2, -3);
        signals.vehicle(3, 0, 605007);
        expect(signals, 610006, 0, 0, -1, -2, 0);
        signals.vehicle(2, 4, 610007);
        expect(signals, 999999, 3, 0, -1, -2, 0);
        signals.clearMap();
        expect(signals, 999999, 0, 0, -1, -2, 0);
        signals.unavailable(2);
        expect(signals, 999999, 3, 0, 0, -2, 0);
        check(signals.decision(999999).contains("carKnown=12"), "known zero differs from unavailable");
    }

    private static final class Host extends LinearLayout implements TrafficPanel.Host {
        final ConcurrentLinkedQueue<Runnable> pending = new ConcurrentLinkedQueue<>();
        final FrameLayout card;
        final int[] colors = new int[4];
        final TrafficPanel panel;

        Host() {
            super(new Context());
            SystemClock.now = 10000;
            card = new FrameLayout(getContext());
            card.layout(0, 0, 968, 620);
            card.addView(this, new FrameLayout.LayoutParams(-2, 72));
            for (int slot = 0; slot < 3; slot++) {
                LayoutParams params = new LayoutParams(72, 72);
                params.leftMargin = 4;
                addView(new View(getContext()), params);
            }
            panel = new TrafficPanel(this);
            card.attach();
        }

        @Override public void post(Runnable task) { pending.add(task); }
        public void paintLight(int direction, int color) { colors[direction] = color; }
        public void finishLights(boolean reverse) {
            setVisibility(reverse || colors[1] + colors[2] + colors[3] != 0 ? VISIBLE : GONE);
        }
        void pump() {
            Runnable task;
            while ((task = pending.poll()) != null) task.run();
        }
        void await(int right) throws Exception {
            long deadline = java.lang.System.nanoTime() + 3000000000L;
            while (colors[3] != right && java.lang.System.nanoTime() < deadline) { pump(); Thread.sleep(2); }
            pump();
            check(colors[3] == right, "restored right=" + right + " actual=" + colors[3]);
        }
    }

    private static void lifecycle() throws Exception {
        CarServiceConnection service = CarServiceConnection.getInstance();
        service.reset();
        service.put(1, 1); service.put(2, 2); service.put(3, 3);
        Host host = new Host();
        host.await(3);
        check(host.colors[1] == 1 && host.colors[2] == 2, "all directions restored independently");
        check(service.listeners.size() == 1, "one shared service listener");
        service.emit(3, 0, 1); host.pump(); host.await(0);
        host.panel.vehicle(3, 3); host.pump();
        check(host.colors[3] == 0, "OEM UI callback cannot resurrect unavailable property");
        service.emit(3, 3, 0); host.pump(); host.await(3);
        host.card.setVisibility(View.GONE); host.getViewTreeObserver().layout();
        service.emit(3, 1, 0); host.pump();
        host.card.setVisibility(View.VISIBLE); host.getViewTreeObserver().layout(); host.await(1);
        service.put(3, 2);
        host.card.setVisibility(View.GONE); host.getViewTreeObserver().layout();
        host.card.setVisibility(View.VISIBLE); host.getViewTreeObserver().layout(); host.await(2);
        service.disconnect(); host.pump(); host.await(0);
        host.panel.vehicle(3, 3); host.pump();
        check(host.colors[3] == 0, "late UI callback after disconnect ignored");
        service.put(3, 3); service.connect(); host.await(3);
        service.error(3); host.pump(); host.await(0);
        service.emit(3, 1, 0); host.pump(); host.await(1);
        host.card.detach(); host.pump();
        check(service.listeners.isEmpty(), "listener removed on detach");
        service.put(3, 2); host.card.attach(); host.await(2);
        host.card.detach();
        check(TrafficPanel.report().contains("carPolicy=property"), "export records property policy");
        check(TrafficPanel.report().contains("disconnected"), "export records disconnection");
    }

    private static void race() throws Exception {
        CarServiceConnection service = CarServiceConnection.getInstance();
        service.reset(); service.put(3, 3); service.holdRight();
        Host host = new Host();
        check(service.readStarted.await(3, java.util.concurrent.TimeUnit.SECONDS), "snapshot read started");
        service.emit(3, 0, 0); host.pump();
        service.releaseRead.countDown();
        check(service.readFinished.await(3, java.util.concurrent.TimeUnit.SECONDS), "snapshot read finished");
        Thread.sleep(30); host.pump();
        check(host.colors[3] == 0, "older snapshot cannot overwrite newer zero");
        host.card.detach();
        service.holdRight(); service.put(3, 3); host.card.attach();
        check(service.readStarted.await(3, java.util.concurrent.TimeUnit.SECONDS), "reattach read started");
        service.disconnect(); host.pump(); service.releaseRead.countDown();
        check(service.readFinished.await(3, java.util.concurrent.TimeUnit.SECONDS), "disconnected read finished");
        Thread.sleep(30); host.pump();
        check(host.colors[3] == 0, "disconnect invalidates pending snapshot");
        host.card.detach();
    }

    private static void unavailable() throws Exception {
        CarServiceConnection service = CarServiceConnection.getInstance();
        service.reset(); service.put(1, 1); service.put(2, 2); service.put(3, 3);
        Host host = new Host(); host.await(3);
        service.emit(3, 4, 0); host.pump(); host.await(0);
        check(host.colors[1] == 1 && host.colors[2] == 2, "invalid right does not clear other directions");
        service.emit(3, 3, 0); host.pump(); host.await(3);
        CarPropertyValue wrongType = new CarPropertyValue(0x26400817, 4, 0, "3");
        for (com.hozonauto.libs.carmanager.CarServiceListener listener : service.listeners) listener.onChangeEvent(wrongType);
        host.pump(); host.await(0);
        service.emit(3, 3, 0); host.pump(); host.await(3);
        service.manager.values.remove(3);
        host.card.setVisibility(View.GONE); host.getViewTreeObserver().layout();
        host.card.setVisibility(View.VISIBLE); host.getViewTreeObserver().layout(); host.await(0);
        check(host.colors[1] == 1 && host.colors[2] == 2, "missing snapshot invalidates only missing property");
        service.emit(3, 3, 0); host.pump(); host.await(3);
        service.holdRight();
        host.card.setVisibility(View.GONE); host.getViewTreeObserver().layout();
        host.card.setVisibility(View.VISIBLE); host.getViewTreeObserver().layout();
        check(service.readStarted.await(3, java.util.concurrent.TimeUnit.SECONDS), "pending read before detach");
        host.card.detach(); service.releaseRead.countDown();
        check(service.readFinished.await(3, java.util.concurrent.TimeUnit.SECONDS), "detached read released");
        Thread.sleep(30); host.pump();
        check(service.listeners.isEmpty(), "detached read cannot re-register listener");
        check(TrafficPanel.report().contains("wrong_type") && TrafficPanel.report().contains("out_of_range raw=4"), "bounded input rejection diagnostics");
    }

    private static void incident(String path) throws Exception {
        TrafficSignals signals = new TrafficSignals();
        Pattern event = Pattern.compile(" car=([123])/([0-3]) " );
        int rows = 0, snapshots = 0, milestones = 0;
        boolean knownRight = false;
        int latestRight = 0;
        for (String line : Files.readAllLines(Paths.get(path), StandardCharsets.UTF_8)) {
            rows++;
            JSONObject entry = new JSONObject(line);
            String trace = entry.getString("trace");
            if (!trace.contains(" map=")) continue;
            snapshots++;
            long now = Long.parseLong(trace.substring(0, trace.indexOf(' ')));
            Matcher input = event.matcher(trace);
            if (input.find()) {
                int direction = Integer.parseInt(input.group(1));
                int color = Integer.parseInt(input.group(2));
                signals.vehicle(direction, color, now);
                if (direction == 3) { knownRight = true; latestRight = -color; }
            }
            String map = trace.split(" map=", 2)[1].split(" car=", 2)[0];
            check(new JSONArray(map).getInt(3) == 0, "incident map right is absent");
            if (knownRight) check(signals.display(0, true, now)[3] == latestRight, "incident property held at line " + entry.getInt("archive_line"));
            int sourceLine = entry.getInt("archive_line");
            if (sourceLine == 133 || sourceLine == 170 || sourceLine == 178 || sourceLine == 201) {
                int expected = sourceLine == 133 || sourceLine == 178 ? -3 : 0;
                check(signals.display(0, true, now)[3] == expected, "incident milestone " + sourceLine);
                milestones++;
            }
        }
        check(rows == 207 && snapshots == 104 && milestones == 4, "complete original incident window");
    }

    public static void main(String[] args) throws Exception {
        if ("policy".equals(args[0])) policy();
        else if ("lifecycle".equals(args[0])) lifecycle();
        else if ("race".equals(args[0])) race();
        else if ("unavailable".equals(args[0])) unavailable();
        else if ("incident".equals(args[0])) incident(args[1]);
        else throw new IllegalArgumentException(args[0]);
        java.lang.System.out.println(args[0] + ": " + checks + " checks passed");
    }
}
