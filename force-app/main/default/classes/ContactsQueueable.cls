public class ContactsQueueable implements System.Queueable 
{
    Public Account accRecord;
    
    Public ContactsQueueable(Account acc)
    {
        accRecord = acc;
    }
    
    Public Void Execute(System.QueueableContext qContext)
    {
        if(accRecord != null)
        {
            Contact con = new Contact();
            con.FirstName = 'Aarav';
            con.LastName = 'Sharma';
            con.Email = 'aarav.sharma.demo@example.com';
            con.Title = 'Rajasthan Sample Works';
            con.AccountId = accRecord.id;
            
            insert con;
        }
    }
}