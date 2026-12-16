@isTest
public class VerifyPhoneNumbers_UnitTest {
    
    @testsetup
    Public static void setupData(){
        Account acc = TestUtility.prepareAccount('verify Num');
        insert acc;
        Contact con = TestUtility.prepareContact(acc.Id, 'firstName', 'lastName', 'verifynum@gmail.com');
        insert con;
    }

}