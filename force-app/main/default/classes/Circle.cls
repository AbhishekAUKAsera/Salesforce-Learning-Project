public class Circle extends Shape {
	
    public void fun(){
        Integer radius = getRadius();
        Decimal area = 3.14 * radius * radius;
        System.debug('Area of Circle ' + area);
    }
    public override void area(){
        Integer radius = getRadius();
        Decimal area = 3.14 * radius * radius;
        System.debug('Area of Circle ' + area);
    }
}