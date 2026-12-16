public class MathOperationsHelper {
	
    public static void Addition(integer firstNumber, integer secondNumber){
        System.debug('Addition result is ' + (firstNumber + secondNumber));
    }
    
    public static void Multiply(integer x, integer y, integer z){
        System.debug('Multiply result is ' + (x * y * z));
    }
    
    public static void Division(integer x, integer y){
        if(y > 0){
            System.debug('Division result is ' + (x / y));
        }else{
            System.debug('Division result cannot be performed');
        }
    }
    
    public static void Remainder(integer x, integer y){
        if(y > 0){
            System.debug('Remainder value is ' + Math.Mod(x, y));
        }else{
            System.debug('Modulus operation cannot be performed');
        }
    }
}