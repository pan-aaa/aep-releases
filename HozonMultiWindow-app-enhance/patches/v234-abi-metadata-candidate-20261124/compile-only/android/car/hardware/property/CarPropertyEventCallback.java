package android.car.hardware.property;
import android.car.hardware.CarPropertyValue;
public interface CarPropertyEventCallback {
 void onChangeEvent(CarPropertyValue value);
 void onErrorEvent(int propertyId,int areaId);
}
