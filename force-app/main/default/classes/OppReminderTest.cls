@isTest
public class OppReminderTest {

    public static String CRON_EXP = '0 0 0 15 3 ? 2022';
    
    @isTest
    public static void testScheduledJob(){
        List<Opportunity> oppList = new List<Opportunity>();
        for(Integer i=1; i <= 5; i++){
            Opportunity opp = new Opportunity();
            opp.Name = 'OppTest' + i;
            opp.stageName = 'Prospecting';
            opp.CloseDate = Date.Today().AddYears(-7);
            oppList.add(opp);
        }
        insert oppList;
        Set<Id> OppIds = new Set<Id>();
        for(Opportunity opp : oppList){
            OppIds.Add(opp.Id);
        }
        Test.startTest();
        String JobId = System.Schedule('Create Task', CRON_EXP, new OppReminder());
        Test.stopTest();
        
        List<Task> taskList = [SELECT Id FROM Task WHERE WhatId IN:OppIds];
        System.assertEquals(5, taskList.size());
        /*
         OppReminder rem = new OppReminder();
			//Seconds minutes Hours Day_of_month Month Day_of_week optional_year
			String sch = '20 30 22 2 11 ?';
			String jobId = System.Schedule('Create Task', sch, rem);
        */
        /*
         How to abort the cron expression
			List<CronTrigger> JobIdList = new List<CronTrigger>();
			JobIdList = [SELECT id FROM CronTrigger];
			for(CronTrigger job : JobIdList){
				System.abortJob(job.Id);
			}
         */
    }
}