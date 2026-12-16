@isTest
public class AccountTriggerUnitTest {
    public static testmethod void accountTriggerTest(){
        
        Account acc = new Account();
        acc.Name = 'Testing AccountTrigger and AccountTriggerHandler';
        acc.Active__c = 'Yes';
        acc.SLA__c = 'Gold';
        acc.SLAExpirationDate__c = system.today();
        acc.SLASerialNumber__c = '6473393';
        
        insert acc;
        
        List<Opportunity> lstOppty = new List<Opportunity>();
        for(integer i = 0; i < 10; i++){
            Opportunity opp = new Opportunity(Name = 'Test Opportunity' + String.valueOf(i), closeDate = System.today().addMonths(12),
                                             StageName='closed Won', AccountId = acc.Id);
                lstOppty.add(opp);
        }
        insert lstOppty;
        
        Test.startTest();
        Try{
            Delete acc;  
        }
        Catch(System.Exception ex){
            
        }
        Test.stopTest();
    }
}