@isTest
public class DemoClassTest1 {
    
    @isTest static void testingMultiply(){
        Integer k = DemoClass1.multiply(10, 10);
        Assert.areEqual(100, k);
    }

}