package android.car.hardware.property;
import android.car.hardware.CarPropertyValue;
public interface CarPropertyManager$CarPropertyEventCallback {
 void onChangeEvent(CarPropertyValue value);
 void onErrorEvent(int propertyId,int areaId);
 default void onErrorEvent(int propertyId,int areaId,int errorCode){ onErrorEvent(propertyId,areaId); }
}