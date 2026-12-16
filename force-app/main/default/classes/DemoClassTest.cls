@isTest
public class DemoClassTest {
    
	@isTest static void testingCalculate(){
        Integer i = DemoClass.calculate('Add', 100, 100);
        System.assertEquals(200, i); //assert and assertEquals both are same.
        //System.assert(200 == i);
    }
    @isTest static void testingSub(){
        Integer j = DemoClass.calculate('Sub', 100, 100);
        System.assertEquals(0, j);
    }
   /* @isTest static void testingMultiply(){
        Integer k = DemoClass1.multiply(10, 10);
        Assert.areEqual(100, k);
    }*/
}