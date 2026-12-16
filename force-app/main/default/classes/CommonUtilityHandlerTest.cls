@isTest
private class CommonUtilityHandlerTest {

    static testmethod void TestCommonMethods(){
        System.AssertEquals(550, CommonUtilityHandler.Addition(100, 450));
        System.AssertEquals(20450, CommonUtilityHandler.Addition(20000, 450));
        System.AssertEquals(4500, CommonUtilityHandler.Multiply(10, 45, 10));
        System.AssertEquals(true, CommonUtilityHandler.checkEquals('WELCOME', 'welcome'));
        System.AssertEquals(false, CommonUtilityHandler.checkEquals('WELCOME1', 'welcome'));
        System.AssertEquals(true, CommonUtilityHandler.checkEqualsWithCase('welcome', 'welcome'));
        System.AssertEquals(false, CommonUtilityHandler.checkEqualsWithCase('WELCOME', 'welcome'));
        System.AssertEquals('WELCOMEhello', CommonUtilityHandler.Concatenate('WELCOME', 'hello'));
    }
}