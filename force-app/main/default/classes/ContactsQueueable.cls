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
            con.FirstName = 'Queueable';
            con.LastName = 'Contact Record';
            con.Email = 'abhishek.a.kasera@accenture.com';
            con.Title = 'Package App Development Senior Analyst Management Level 10';
            con.AccountId = accRecord.id;
            
            insert con;
        }
    }
}