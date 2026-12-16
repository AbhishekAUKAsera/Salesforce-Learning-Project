@isTest
public class CalculateCaseOriginTest {
  	@isTest
    public static void testCountCases(){
        List<Account> accList = new List<Account>();
        
        for(integer i=1; i<=5; i++){
            Account acc = new Account(Name='Test'+i);
            accList.add(acc);
        }
        insert accList;
        
        List<case> caseList = new List<Case>();
        List<Id> accIds = new List<Id>();
        
        for(Account acc : accList){
            accIds.add(acc.Id);
            for(Integer i=1; i<3; i++){
                Case c = new Case();
                c.Status = 'New';
                c.origin = 'Phone';
                c.AccountId = acc.Id;
                caseList.add(c);
            }
            for(Integer i=1; i<3; i++){
                Case c = new Case();
                c.Status = 'New';
                c.origin = 'Email';
                c.AccountId = acc.Id;
                caseList.add(c);
            }
            for(Integer i=1; i<3; i++){
                Case c = new Case();
                c.Status = 'New';
                c.origin = 'Web';
                c.AccountId = acc.Id;
                caseList.add(c);
            }
        }
        insert caseList;
        
        Test.startTest();
        CalculateCaseOrigin.countCasesBasedOnOrigin(accIds);
        Test.stopTest();
        
        List<Account> updatedAcc = new List<Account>();
        updatedAcc = [SELECT Id, Cases_through_Email__c, Cases_through_Phone__c, Cases_through_web__c FROM Account
                     WHERE Id In:accIds];
        System.assertEquals(2, updatedAcc[0].Cases_through_Email__c);
        System.assertEquals(2, updatedAcc[0].Cases_through_Phone__c);
        System.assertEquals(2, updatedAcc[0].Cases_through_web__c);
    }
}