public class Q_classDemo_2 implements System.Queueable {
	Public Id ParentId;
    
    Public Q_classDemo_2(Id accountId){
        this.parentId = accountId;
    }
    Public void Execute(QueueableContext content){
        Contact con = new Contact(LastName='CONTACT2', FirstName='Queueable2', AccountId=this.parentId);
        insert con;
        
    }
}