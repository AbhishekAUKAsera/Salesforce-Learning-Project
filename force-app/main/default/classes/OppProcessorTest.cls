@isTest
public class OppProcessorTest {
 @isTest
    private static void testBatchClass(){
        List<Opportunity> oppList = new List<Opportunity>();
        for(integer i = 0; i < 200; i++){
            oppList.add(new Opportunity(name='Test'+i, StageName='Prospecting', closeDate=System.today()));
        }
        insert oppList;
        
        Test.startTest();
        OppProcessor oppProcess = new OppProcessor();
        Id batchId = Database.executeBatch(oppProcess, 200);
        Test.stopTest();
        
        List<Opportunity> updatedOpps = [SELECT Id FROM Opportunity WHERE LeadSource='Web'];
        System.assertEquals(200, updatedOpps.size());
    }
}