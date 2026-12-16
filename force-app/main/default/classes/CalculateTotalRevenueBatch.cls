global class CalculateTotalRevenueBatch implements Database.batchable<Sobject>, Database.Stateful {
    global decimal totalAnnualRevenue = 0.0;
    
    global Database.QueryLocator Start(Database.BatchableContext bc){
        String SelectAccounts = 'SELECT Id, Name, AnnualRevenue FROM Account WHERE AnnualRevenue != null';
        return Database.getQueryLocator(selectAccounts);
    }
    global void execute(Database.BatchableContext bContext, List<Sobject> recordsToProcess){
        if(!recordsToProcess.isEmpty()){
            for(sobject objRecord : recordsToProcess){
                Account acc = (Account)objRecord;
                totalAnnualRevenue = totalAnnualRevenue + acc.AnnualRevenue;
            }
            System.debug('TOTAL ANNUAL REVENUE ' + totalAnnualRevenue);
        }
    }
    global void Finish(Database.batchableContext bContext){
        System.debug('Batch Job Id is.. : ' + bContext.getJobId());
        AsyncApexJob jobDetails = [SELECT Id, Status, TotalJobItems, JobItemsProcessed, NumberofErrors,CreatedBy.Email
                                  FROM AsyncApexJob WHERE Id =:bContext.getJobId()];
    }
}