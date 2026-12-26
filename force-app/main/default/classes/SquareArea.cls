public class SquareArea extends AreaCalculator {
  public override void computeArea() {
    integer side = 10;
    decimal area;
    area = side * side;
    system.debug(' Area of Square is = ' + area);
  }
}