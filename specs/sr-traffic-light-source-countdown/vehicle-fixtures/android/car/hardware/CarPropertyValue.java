package android.car.hardware;

public final class CarPropertyValue {
    private final int property, area, status;
    private final Object value;
    public CarPropertyValue(int property, int area, int status, Object value) {
        this.property = property; this.area = area; this.status = status; this.value = value;
    }
    public int getPropertyId() { return property; }
    public int getAreaId() { return area; }
    public int getStatus() { return status; }
    public Object getValue() { return value; }
}
