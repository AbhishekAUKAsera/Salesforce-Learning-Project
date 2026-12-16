public class OppProcessor implements Database.Batchable<Sobject>, Database.stateful {
	public integer recordCount = 0;
    
    public Database.queryLocator start(Database.BatchableContext bc){
        return Database.getQueryLocator([SELECT Id, Name FROM Opportunity]);
    }
    public void execute(Database.BatchableContext bc, List<Opportunity> Opps){
        for(Opportunity Op : Opps){
            op.LeadSource = 'Web';
        }
        update Opps;
        recordCount = recordCount + Opps.size();
    }
    public void finish(Database.BatchableContext bc){
        System.debug('Total Records Processed ' + recordCount);
    }
}