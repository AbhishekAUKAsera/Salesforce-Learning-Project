public class laptops {
    public string companyName;
    public static string name;
    Public string Processor;
    public integer ramsize;
    
    //Whenever We have same variable name at class level and constructor level then we need to call that class variable 
    //using this keyword in constructor 
    
    /*public laptops(String companyName){
System.debug('company name in constructor ' + companyName);
this.companyName = companyName;
//this.classvariableName = ConstructorvariableName;
}*/
    public laptops(String companyName){
        System.debug('company name in constructor ' + companyName);
        this.companyName = companyName;
    }
    public laptops(String companyName, string Processor){
        System.debug('company name in constructor ' + companyName);
        this.companyName = companyName;
        this.Processor = Processor;
    }
    public laptops(String companyName, string Processor, Integer ramsize){
        System.debug('company name in constructor ' + companyName);
        this.companyName = companyName;
        this.Processor = Processor;
        this.ramsize = ramsize;
    }
    
    public void printCompanyName(){
        //Instance Method can reference any variable..
        System.debug('Company name within printCompanyName ' + companyName);
        System.debug('Can Instance MEthod refer the static variable ' + name);
        
        if(companyName != null){
            System.debug('Company Name within printName method ' + companyName);
        }else if(companyName != null && processor != null){
            System.debug('companyName ' + companyName);
            System.debug('Processor ' + processor);
        }else if(companyName != null && processor != null && ramsize != null){
            System.debug('companyName ' + companyName);
            System.debug('Processor ' + processor);
            System.debug('ramsize ' + ramsize);
        }
    }
    //Class method or static method.
    public static void printCompanyNamestatically(){
        //Static method cant reference the instance variable we can only refer the static variables in this case.
        System.debug('Company name within printCompanyNamestatically ' + name);
    }
    public static void printName(){
        
    }
}