public class FutureDemo {
    
    public void invokeFutureCall(){
        
        Account acc = [Select id, name from Account Limit 1][0];
        
        String primitiveValue = 'Input to Future MEthod';
        List<String> listofPrimitivevalue = new List<string> {primitiveValue};
        futureMethod1(listofPrimitivevalue);
        futureMethod2();
        futureMethod3();
    }
    
    @future
    public static void futureMethod1(List<String> inputParam){
        System.debug('Inside future Method 1 ' + inputParam);
    }
    @future
    public static void futureMethod2(){
        System.debug('Inside future Method 2');
    }
    @future
    public static void futureMethod3(){
        System.debug('Inside future Method 3');
    }

}