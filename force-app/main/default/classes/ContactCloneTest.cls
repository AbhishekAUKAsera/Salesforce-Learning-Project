@isTest
public class ContactCloneTest {
	@testSetup
    static void setup(){
        List<Account> accList = new List<Account>();
        for(integer i = 1; i<=5; i++){
            Account acc = new Account();
            acc.Name = 'Queue' + i;
            acc.Industry = 'Media';
            accList.add(acc);
        }
        insert accList;
    }
    @isTest
    public static void TestContactClone(){ 
        Contact con = new Contact(LastName='QueueableApex');
        insert con;
        String industryValue = 'Media';
        Test.startTest();
        	ContactClone conClone = new ContactClone(con, industryValue);
        	Id jobId = System.enqueueJob(conClone);
        Test.stopTest();
        System.AssertEquals(5, [SELECT count() FROM Contact WHERE AccountId IN (SELECT Id FROM Account WHERE Industry='Media')]);
    }
}