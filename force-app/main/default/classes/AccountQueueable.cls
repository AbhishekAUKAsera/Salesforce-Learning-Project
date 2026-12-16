public class AccountQueueable implements Queueable{
    
    public void Execute(QueueableContext qContext){
        Account acc = new Account();
        acc.Name = 'Acko Insurance';
        acc.Rating = 'Hot';
        acc.Industry = 'Banking';
        acc.Type = 'Prospect';
        acc.Ownership = 'Public';
        acc.AnnualRevenue = 569000;
        acc.Phone = '6690946891';
        acc.Fax = '1111000033';
        acc.Website = 'https://www.canva.com/en_in/?clickId=05ix74Sn1xyPW5yTY43wPVPlUkpRg-wAZ2I0RA0&utm_medium=affiliate&utm_source=Opera%E2%80%8A_1943907&irgwc=1&afsrc=1';
        acc.Active__c = 'Yes';
        
        insert acc;
        
        if(acc != null){
            id contactsJobId = System.enqueueJob(new ContactsQueueable(acc));
        }   
    }   
}