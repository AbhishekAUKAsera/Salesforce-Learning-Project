@isTest
public class DailyOppProcessorTest {
    @isTest
    private static void testScheduledApex(){
        //This Cron Expression for every Mid Night execution.
        String sch = '0 0 0 ? * * *';
        List<Opportunity> oppList = new List<Opportunity>();
        
        for(integer i =0; i < 500; i++){
            if(i<250){
                oppList.Add(new Opportunity(Name='Test'+i, StageName='Prospecting', CloseDate=System.Today()));
            }else{
                oppList.Add(new Opportunity(Name='Test'+i, StageName='Prospecting', CloseDate=System.Today(), LeadSource='Other')); 
            }
        }
        insert oppList;
        
        Test.startTest();
        String jobId = System.Schedule('Process Opportunities', sch, new DailyOppProcessor());
        Test.stopTest();
        
        List<Opportunity> updatedoppList = [SELECT Id, LeadSource FROM Opportunity WHERE LeadSource='Web'];
        System.assertEquals(200, updatedoppList.Size());
        
        
    }
}