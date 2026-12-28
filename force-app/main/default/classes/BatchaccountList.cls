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
            if(acc.Name.contains('Updated by Batch job'))
            {
                acc.Name.removeEndIgnoreCase('Updated by Batch job');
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
        mail.setSubject('Account name is Updated with Bharat.');
        mail.setPlainTextBody('The Account Name using the Batch Class BatchaccountList is Successfully Updated with Bharat.');
        Messaging.sendEmail(new Messaging.SingleEmailMessage[]{mail});
        
    }
    global void execute(SchedulableContext sc){
        BatchaccountList bclist = new BatchaccountList();
        database.executeBatch(bclist);
    }
    
}