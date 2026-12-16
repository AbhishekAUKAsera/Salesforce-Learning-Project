Global class UpdateAccountBatch Implements Database.Batchable<Sobject> {
    
    Global Database.QueryLocator Start(Database.BatchableContext bc){
        String AccountsQuery = 'SELECT Id, Name, Rating, Industry, AnnualRevenue, Phone, Fax, Website FROM Account';
        Return Database.getQueryLocator(AccountsQuery);
    }
    Global void Execute(Database.BatchableContext bc, List<Sobject> recordsToProcess){
        List<Account> accountsToUpdate = new List<Account>();
        for(Sobject obj : recordsToProcess){
            Account accRecord = (Account)obj;
            accRecord.Website = 'www.forsyinc.com';
            accRecord.Phone = '9363738999';
            accRecord.Fax = '888888888';
            accRecord.Industry = 'Insurance';
            
            accountsToUpdate.add(accRecord);
        }
        if(!accountsToUpdate.isEmpty()){
            update accountsToUpdate;
        }
    }
    Global void Finish(Database.BatchableContext bc){
        System.debug('Batch Job Id ' + bc.getJobId());
        AsyncApexJob jobDetails = [SELECT Id, Status, TotalJobItems, jobItemsProcessed, NumberofErrors, Createdby.Email
                                  FROM AsyncApexJob WHERE Id =: bc.getJobId()];
    }

}