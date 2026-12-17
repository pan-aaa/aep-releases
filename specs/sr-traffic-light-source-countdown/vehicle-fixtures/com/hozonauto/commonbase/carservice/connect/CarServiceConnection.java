package com.hozonauto.commonbase.carservice.connect;

import android.car.hardware.CarPropertyValue;
import android.car.hardware.property.CarPropertyManager;
import com.hozonauto.libs.carmanager.CarServiceListener;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.CountDownLatch;

public final class CarServiceConnection {
    private static final CarServiceConnection INSTANCE = new CarServiceConnection();
    public final CopyOnWriteArrayList<CarServiceListener> listeners = new CopyOnWriteArrayList<>();
    public final CarPropertyManager manager = new CarPropertyManager(this);
    public CountDownLatch readStarted, releaseRead, readFinished;
    public volatile boolean connected = true;
    public static CarServiceConnection getInstance() { return INSTANCE; }
    public boolean addListener(CarServiceListener listener) { return listeners.addIfAbsent(listener); }
    public boolean removeListener(CarServiceListener listener) { return listeners.remove(listener); }
    public CarPropertyManager getCarPropertyManager() { return connected ? manager : null; }
    public void reset() { listeners.clear(); manager.values.clear(); connected = true; releaseRead = null; }
    public static int property(int direction) { return direction == 1 ? 0x21400816 : 0x26400817; }
    public static int area(int direction) { return direction == 1 ? 0 : direction == 2 ? 1 : 4; }
    public void put(int direction, int color) {
        manager.values.put(direction, new CarPropertyValue(property(direction), area(direction), 0, color));
    }
    public void emit(int direction, int color, int status) {
        CarPropertyValue value = new CarPropertyValue(property(direction), area(direction), status, color);
        manager.values.put(direction, value);
        for (CarServiceListener listener : listeners) listener.onChangeEvent(value);
    }
    public void disconnect() { connected = false; for (CarServiceListener listener : listeners) listener.onDisconnect(); }
    public void connect() { connected = true; for (CarServiceListener listener : listeners) listener.onConnectSuccess(); }
    public void error(int direction) {
        for (CarServiceListener listener : listeners) listener.onErrorEvent(property(direction), area(direction));
    }
    public void holdRight() {
        readStarted = new CountDownLatch(1); releaseRead = new CountDownLatch(1); readFinished = new CountDownLatch(1);
    }
}
