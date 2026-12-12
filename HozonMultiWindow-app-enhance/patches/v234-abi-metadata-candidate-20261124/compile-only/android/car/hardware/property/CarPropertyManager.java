package android.car.hardware.property;
import android.car.hardware.CarPropertyValue;
public class CarPropertyManager {
 public native android.car.hardware.CarPropertyConfig<?> getCarPropertyConfig(int id);
 public native String getReadPermission(int id);
 public native android.car.hardware.CarPropertyValue<?> getProperty(int id,int area);
 public native boolean registerCallback(CarPropertyManager$CarPropertyEventCallback cb,int id,float rate);
 public native void unregisterCallback(CarPropertyManager$CarPropertyEventCallback cb,int id);
}
