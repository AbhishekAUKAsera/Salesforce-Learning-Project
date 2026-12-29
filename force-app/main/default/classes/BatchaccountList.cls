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
            if(acc.Name != null && acc.Name.contains('Updated by Batch job'))
            {
                //acc.Name = acc.Name.removeEndIgnoreCase('Updated by Batch job');
                acc.Name = acc.Name.replace('Updated by Batch job', '').trim();
                accountlist.add(acc);
            }  
        }
        if(accountlist.size()>0 && !accountlist.isEmpty())
        {
            update accountlist;
        }  
    }
    global void Finish(Database.BatchableContext bc)
    {
        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        String[] toAddresses = new String[] {'abhishek6966@gmail.com'};
        mail.setToAddresses(toAddresses);
        mail.setSubject('Removing the text "Updated by Batch job" from Account Name using Batch Class BatchaccountList');
        mail.setPlainTextBody('Hello Abhishek, \n\nThe Batch job has been completed successfully and the text "Updated by Batch job" has been removed from the Account Name field for all the records where it was present. \n\nBest regards, \nYour Salesforce Batch Job');
        Messaging.sendEmail(new Messaging.SingleEmailMessage[]{mail});
        
    }
    global void execute(SchedulableContext sc){
        BatchaccountList bclist = new BatchaccountList();
        database.executeBatch(bclist);
    }
    
}