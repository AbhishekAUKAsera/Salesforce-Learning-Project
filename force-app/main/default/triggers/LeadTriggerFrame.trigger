trigger LeadTriggerFrame on Lead (before insert, after insert, before update, after update, before delete, after delete,
                                 after undelete) {
  /*  
    Set<String> companyNames = new Set<String>();
    Map<String, Id> accountNamesToId = new Map<String, Id>();
    List<Case> newCases = new List<Case>();
    for(Lead l : Trigger.New){
        companyNames.Add(l.Company);
    }
    //Get All Existing Accounts With the same Name as the leads being inserted
    List<Account> existingAccounts = [SELECT Name from Account Where Name IN : companyNames];
    for(Account a : existingAccounts){
        accountNamesToId.put(a.Name, a.Id);
    }
    for(Lead l : Trigger.New){
        if(accountNamesToId.KeySet().contains(l.Company)){
            Case c = new Case();
            c.AccountId = accountNamesToId.get(l.Company);
            c.Subject = 'Account already exists for ' + l.Company;
            c.Status = 'New';
            
            newCases.add(c);
        }
    }
    insert newCases;
*/
    
    //USING TRIGGER FRAMEWORK
    system.debug('Lead Trigger Running');
    new LeadTriggerHandler().run();
}