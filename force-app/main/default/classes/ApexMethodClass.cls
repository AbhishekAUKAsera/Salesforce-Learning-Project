public class ApexMethodClass{
    
    public ApexMethodClass(Integer n){
        Integer i = 1 + 2 + 4 + 8 + 64 + 128 + 256 + 512 + 1024 + n;
        System.debug('The value of i in Constructor ' + i);
    }
    public static void demoMethod(){
        
        ApexMethodClass amc = new ApexMethodClass(1);
        String s = 'Salesforce Noob';
        primitiveMethod(s);
        System.debug('demo method ' + s);
        
        //Pass by Reference
        List<Integer> emptyList = new List<Integer>();
        System.debug('emptyList ' + emptyList);
        nonprimitiveMethod(emptyList);
        System.debug('emptyList after adding value in ListToFill ' + emptyList);
    }
    
    public static void primitiveMethod(String myString){
        System.debug('myString in Primitive Method:' + myString);
        myString = 'AU Small Finance Bank';
        System.debug('myString in Primitive Method at line 10:' + myString);
    }
    
    public static void nonprimitiveMethod(List<Integer> ListToFill){
        System.debug('List to Fill before adding value ' + ListToFill);
        ListToFill.add(10);
        ListToFill.add(20);
        ListToFill.add(30);
        System.debug('List to Fill after adding value ' + ListToFill);
    }
}