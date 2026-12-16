public class RectangleArea extends AreaCalculator {
  public override void computeArea() {
    integer length = 5;
    integer breadth = 10;
    decimal area;
    Area = length * breadth;
    system.debug(' Area of Rectangle is = ' + area);
  }
}