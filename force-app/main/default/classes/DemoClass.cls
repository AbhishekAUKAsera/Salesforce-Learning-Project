public class DemoClass {
    
    public static void CallMethod(){
        Decimal value = Calculate('Add', 1, 2);
        System.debug('Value ' + value);
    }
    public static Integer calculate(String Operation, Integer num1, Integer num2){   
        if(Operation == 'Add'){
            return num1 + num2;
        }
        else{
            return num1 - num2;
        }
    } 
    
}