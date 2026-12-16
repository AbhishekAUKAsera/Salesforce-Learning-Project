public class Rectangle extends Shape {
	
    public override void area(){
        Integer answer = getLength() * getBreadth();
        System.debug('Area of Rectangle: ' + answer);
    }

    public void CalculateArea(){
        Decimal length = 5.5, breadth=6;
        Decimal a = length * breadth;
        System.debug('Area is  ' + a);
    }
    public void CalculatePerimeter(){
        Decimal length = 5.5, breadth=6;
        Decimal p = 2 * (length + breadth);
        System.debug('Perimeter is ' + p);
    }
}