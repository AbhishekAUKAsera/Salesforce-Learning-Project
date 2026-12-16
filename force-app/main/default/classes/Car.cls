public class Car {
    public string Name;
    public string Model;
    public String Year;
    public String Company;
    public String Type;
    
    public Car(String Name, String Type){
        this.Name = Name;
        this.Type = Type;
    }
    public Car(string Name){
        this.Name = Name;
    }
    /*public Car(String Name, String Model){
        this.Name = Name;
        this.Model = Model;
    }*/
    public Car(){
        
    }
    public Car(String Name, String model, String year, String Company, String Type){
        this.Name = Name;
        this.model = model;
        this.year = year;
        this.Company = company;
        this.Type = type;
    }
    /*public Car(string Name, String company){
        this.Name = Name;
        this.Company = Company;
    }
    public Car(String year){
        this.year = year;
    }*/
    public static void printCarInformation(){ 
    }
    public void printCarName(){
    }
    public static void printCarYear(){
        
    }
    public static void printCarModel(){
        
    }
    public void printCarType(){
        
    }
    public void printCarNameYear(){
        
    }
    public void printCarNameModel(){
        
    }
    public static void printCarNameType(){
        
    }
    
}