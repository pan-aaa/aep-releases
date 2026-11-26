package android.car.hardware.property;
import android.car.hardware.CarPropertyValue;
public class CarPropertyManager {
 public interface CarPropertyEventCallback { void onChangeEvent(CarPropertyValue value); void onErrorEvent(int propertyId,int areaId); default void onErrorEvent(int propertyId,int areaId,int errorCode){onErrorEvent(propertyId,areaId);} }
 public native android.car.hardware.CarPropertyConfig<?> getCarPropertyConfig(int id);
 public native String getReadPermission(int id);
 public native android.car.hardware.CarPropertyValue<?> getProperty(int id,int area);
 public native boolean registerCallback(CarPropertyEventCallback cb,int id,float rate);
 public native void unregisterCallback(CarPropertyEventCallback cb,int id);
}
