public class Q_classDemo_1 implements System.Queueable {
	Public Id ParentId;
    
    Public Q_classDemo_1(Id accountId){
        this.parentId = accountId;
    }
    Public void Execute(QueueableContext content){
        Contact con = new Contact(LastName='CONTACT', FirstName='Queueable', AccountId=this.parentId);
        insert con;
        
        Q_classDemo_2 job2 = new Q_classDemo_2(this.parentId);
         if(!Test.isRunningTest()){
            Id QueuejobbatchId2 = System.enqueueJob(job2);
        }
        
    }
}