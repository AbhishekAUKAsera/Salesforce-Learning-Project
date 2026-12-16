public class AccountsQueueable implements Queueable{
    public void Execute(QueueableContext qContext){
        Account acc = new Account();
        
        acc.Name = 'Queueable Account';
        acc.Rating = 'Hot';
        acc.Industry = 'Finance';
        acc.Type = 'Prospect';
        acc.Ownership = 'Public';
        acc.AnnualRevenue = 560000;
        acc.Phone = '9988776655';
        acc.Fax = '0001112223';
        acc.Website = 'www.gmail.com';
        acc.Active__c = 'Yes';
        
        insert acc;
        
        if(acc.Id != null){
            System.debug('Account Id ' + acc.Id);
            Id ContactId = System.enqueueJob(new ContactsQueueable(acc));
        }
        
    }
}