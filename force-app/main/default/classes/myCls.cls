public class myCls {
	static final Integer PRIVATE_INT_CONST = 200;
    static final Integer PRIVATE_INT_CONST2;
    
    public static integer calculate(){
        return 90 + 90;
    }
    static {
        PRIVATE_INT_CONST2 = calculate();
       //PRIVATE_INT_CONST2 = 5000;
    }
    public static void PrintStaticFinalValues(){
        System.debug('PRIVATE_INT_CONST ' + PRIVATE_INT_CONST);
        System.debug('PRIVATE_INT_CONST2 ' + PRIVATE_INT_CONST2);
    }
}