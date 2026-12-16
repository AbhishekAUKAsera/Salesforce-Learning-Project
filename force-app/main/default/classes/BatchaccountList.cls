global class BatchaccountList implements Database.Batchable<sobject>, Schedulable
{
    global Database.QueryLocator Start(Database.BatchableContext bc)
    {
        return Database.getQueryLocator([Select id, Name from Account]);
    }
    global void Execute(Database.BatchableContext bc, List<Account>accList)
    {
        List<Account> accountlist = new List<Account>();
        for(Account acc : accList)
        {
            acc.Name = acc.Name + 'Bharat';
            accountlist.add(acc);
        }
        update accountlist;  
    }
    global void Finish(Database.BatchableContext bc)
    {
        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        String[] toAddresses = new String[] {'abhishek.kasera@ksolves.com'};
            mail.setToAddresses(toAddresses);
        mail.setSubject('batch job is completed');
        mail.setPlainTextBody('Successfully Completed by Abhishek Kasera process is done');
        Messaging.sendEmail(new Messaging.SingleEmailMessage[]{mail});
        
    }
    global void execute(SchedulableContext sc){
        BatchaccountList bclist = new BatchaccountList();
        database.executeBatch(bclist);
    }
    
}