@isTest
public class TestClassPd2 {
    @isTest(SeeAllData= true)
    public static void testDeletTrigger(){
        Account testAccount = new Account(name = 'Test1');
        insert testAccount;
        
        List<Account> testAccounts = [Select id, Name from Account where Name Like 'Test%'];
        System.Assert(testAccounts.size() > 0);
        
        delete testAccounts;
        
        testAccounts = [Select id, Name from Account where Name Like 'Test%'];
        System.assert(testAccounts.size() == 0);
        
    }
}