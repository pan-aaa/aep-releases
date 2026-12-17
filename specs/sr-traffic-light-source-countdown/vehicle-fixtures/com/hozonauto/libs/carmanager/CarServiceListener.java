package com.hozonauto.libs.carmanager;
import android.car.hardware.CarPropertyValue;

public interface CarServiceListener {
    void onChangeEvent(CarPropertyValue value);
    void onConnectSuccess();
    void onDisconnect();
    void onErrorEvent(int property, int area);
}
