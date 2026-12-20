public class AllCars implements PetrolCars, ElectricCars {
  public void PetrolCarsDetails() {
      String make = 'TATA';
      String Mmodel = 'Altroz';
      String ModelType = 'Petrol';
      Date Manufactured = Date.newInstance(2025, 2, 13);
      String Color = 'White';
      Decimal Price = 8500000;
      System.debug('Car Brand: ' + make);
      System.debug('Model Name: ' + Mmodel);
      System.debug('Fuel Type: ' + ModelType);
      system.debug('Manufactured Date : ' + manufactured);
      system.debug('Color : ' + color);
      system.debug('Price : ' + price);
  }

  public void ElectricCarsDetails() {
      String make = 'Tesla';
      String ModelType = 'Electric';
      Date manufactured = Date.newInstance(2022, 05, 20);
      String color = 'Blue';
      Decimal price = 4050000;
      system.debug ('Car Brand : ' +make);
      system.debug ('Model  : ' +ModelType);
      system.debug ('Manufactured Date : ' +manufactured);
      system.debug ('Color : ' +color );
      system.debug ('Price : ' +price );
  }
}