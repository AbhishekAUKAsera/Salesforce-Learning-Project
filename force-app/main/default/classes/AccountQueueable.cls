public class AccountQueueable implements Queueable{
    
    public void Execute(QueueableContext qContext){
        Account acc = new Account();
        acc.Name = 'Polycab India Ltd';
        acc.Rating = 'Hot';
        acc.Industry = 'Banking';
        acc.Type = 'Prospect';
        acc.Ownership = 'Public';
        acc.AnnualRevenue = 569000;
        acc.Phone = '6690946891';
        acc.Fax = '1111000033';
        acc.Website = 'https://www.screener.in/company/POLYCAB/consolidated/';
        acc.Active__c = 'Yes';
        
        insert acc;
        
        if(acc != null){
            id contactsJobId = System.enqueueJob(new ContactsQueueable(acc));
        }   
    }   
}