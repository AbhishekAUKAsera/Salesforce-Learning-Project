public with sharing class RectangleWithConstructor {
    Decimal length, breadth;
    /*public RectangleWithConstructor() {
        length = 5.5;
        breadth = 6;
    }*/
    public RectangleWithConstructor(Decimal l, decimal b) {
        length = l;
        breadth = b;
    }
    public void CalculateArea(){
        //Decimal length = 5.5, breadth=6;
        Decimal a = length * breadth;
        System.debug('Area is  ' + a);
    }
    public void CalculatePerimeter(){
       // Decimal length = 5.5, breadth=6;
        Decimal p = 2 * (length + breadth);
        System.debug('Perimeter is ' + p);
    }
}