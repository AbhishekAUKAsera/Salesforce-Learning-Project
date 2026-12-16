global class RemindOppOwners implements Schedulable {

    global void Execute(SchedulableContext ctx){
        List<Opportunity> oppList = [SELECT Id, Name, OwnerId, CloseDate FROM Opportunity WHERE IsClosed = False
                                    AND CloseDate < Today];
        TaskUtils.RemindOwners(oppList);
    }
    
}
 /*
      	RemindOppOwners reminder = new RemindOppOwners();
	  	//Seconds Minutes Hours DayofMonth Month DayofWeek Year
		String sch = '0 0 0 1 9 ? 2024';
		String JobId = System.Schedule('Remind Opp Owners', sch, reminder);
 */