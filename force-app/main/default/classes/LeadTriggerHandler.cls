public class LeadTriggerHandler extends TriggerHandler {
    List<Lead> newLeads;
    public LeadTriggerHandler(){
        newLeads = (List<Lead>)Trigger.New;
    }
    public override void beforeInsert(){
        System.debug('LeadTriggerHandler.beforeInsert running');
        Set<String> companyNames = new Set<String>();
        Map<String, Id> accountNamesToId = new Map<String, Id>();
        List<Case> newCases = new List<Case>();
        for(Lead l : newLeads){
            companyNames.Add(l.Company);
        }
        //Get All Existing Accounts With the same Name as the leads being inserted
        List<Account> existingAccounts = [SELECT Name from Account Where Name IN : companyNames];
        for(Account a : existingAccounts){
            accountNamesToId.put(a.Name, a.Id);
        }
        for(Lead l : newLeads){
            if(accountNamesToId.KeySet().contains(l.Company)){
                Case c = new Case();
                c.AccountId = accountNamesToId.get(l.Company);
                c.Subject = 'Account already exists for ' + l.Company;
                c.Status = 'New';
                
                newCases.add(c);
            }
        }
        insert newCases;
    }
    
}