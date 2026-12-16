public class UpdateParentAccount implements Queueable{
    
    private List<Account> accList;
    private Id parentAccId;
    
    public UpdateParentAccount(List<Account> accRecords, Id id){
        this.accList = accRecords;
        this.parentAccId = id;
    }
    public void Execute(QueueableContext context){
        for(Account acc : accList){
            acc.ParentId = parentAccId;
        }
        Update accList;
    }

}

/*
    List<Account> accList = [SELECT Id, Name FROM Account WHERE Billingstate='USA'];
    Id ParentId = [SELECT Id FROM Account WHERE Name ='Gautam Industries'][0].Id;
    
    UpdateParentAccount UpdateJob = new UpdateParentAccount(accList, ParentId);
    Id jobId = System.enqueueJob(UpdateJob);
 */