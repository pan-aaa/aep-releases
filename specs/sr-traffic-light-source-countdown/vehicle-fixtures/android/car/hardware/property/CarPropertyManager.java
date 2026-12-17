package android.car.hardware.property;

import android.car.hardware.CarPropertyValue;
import com.hozonauto.commonbase.carservice.connect.CarServiceConnection;
import java.util.concurrent.ConcurrentHashMap;

public final class CarPropertyManager {
    public final ConcurrentHashMap<Integer, CarPropertyValue> values = new ConcurrentHashMap<>();
    private final CarServiceConnection service;
    public CarPropertyManager(CarServiceConnection service) { this.service = service; }
    public CarPropertyValue getProperty(int property, int area) {
        int direction = property == 0x21400816 && area == 0 ? 1
                : property == 0x26400817 && area == 1 ? 2 : property == 0x26400817 && area == 4 ? 3 : -1;
        if (direction == -1) throw new AssertionError("wrong OEM property/area");
        CarPropertyValue value = values.get(direction);
        if (direction == 3 && service.releaseRead != null) {
            service.readStarted.countDown();
            try { if (!service.releaseRead.await(3, java.util.concurrent.TimeUnit.SECONDS)) throw new AssertionError("read not released"); }
            catch (InterruptedException failure) { throw new AssertionError(failure); }
            service.readFinished.countDown();
        }
        return value;
    }
}
