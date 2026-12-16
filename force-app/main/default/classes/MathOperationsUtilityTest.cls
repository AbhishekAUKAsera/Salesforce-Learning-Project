@isTest
private class MathOperationsUtilityTest {

    static testmethod void TestMathOperations(){
        MathOperationsUtility.Addition(100, 200, 300);
        MathOperationsUtility.Multiply(100, 100);
        MathOperationsUtility.Division(10, 2);
        MathOperationsUtility.Modulus(10, 3);
    }
}