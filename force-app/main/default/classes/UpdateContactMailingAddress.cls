//Write a batch apex To populate Account Billing Address on related Contact's Mailing Address.Ensure Proper Code Coverage as Well.
public class UpdateContactMailingAddress implements Database.Batchable<Sobject>, Database.Stateful {
	
    public integer recordcount = 0;
    
    public Database.QueryLocator start(Database.BatchableContext bc){
        return Database.getQueryLocator('SELECT Id, BillingStreet, BillingCity, BillingState, BillingCountry, BillingPostalCode,' +
                                        '(SELECT Id, MailingStreet, MailingCity, MailingState, MailingCountry, MailingPostalCode' + 
                                       ' FROM Contacts)' + 'FROM Account WHERE BillingCountry = \'USA\'');
    }
    
    public void Execute(Database.BatchableContext bc, List<Account> accList){
        List<Contact> conList = new List<Contact>();
        
        for(Account acc : accList){
            for(Contact con : acc.Contacts){
                con.MailingStreet = acc.Billingstreet;
                con.MailingCity = acc.BillingCity;
                con.MailingState = acc.BillingState;
                con.MailingCountry = acc.BillingCountry;
                con.MailingPostalCode = acc.BillingPostalCode;
                conList.add(con);
                recordCount++;
            }
        }
        update conList;
        
    }
    public void Finish(Database.BatchableContext bc){
        System.debug('RecordCount => ' + recordCount);
    }
}