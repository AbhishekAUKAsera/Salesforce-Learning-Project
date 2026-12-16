trigger countContact on Contact (after insert, after update, after delete, after undelete) {
    set<Id> setAccountId = new Set<Id>();
    list<Account> lstAc = new list<Account>();
    try{
        if(trigger.isExecuting && trigger.isAfter){
            if(trigger.isDelete){
                for(Contact ct : trigger.old){
                    setAccountId.add(ct.AccountId);
                }
            }
            else{
                for(Contact ct : trigger.new){
                    setAccountId.add(ct.AccountId); 
                }
            }
            AggregateResult [] queryContact = [Select count(id)cti, AccountId aci from Contact where AccountId=: setAccountId
                                               group by AccountId];
            if(queryContact.size() > 0){
                for(AggregateResult ar : queryContact){
                    Id AccId = (Id)ar.get('aci');
                    Integer count = (Integer)ar.get('cti');
                    Account act = new Account(Id=AccId);
                    act.Number_of_Contacts__c = count;
                    
                    lstAc.add(act);
                }
            }
            update lstAc;
        }
    }
    catch(Exception ex){
        system.debug('@@@@ getLineNumber: '+ex.getLineNumber());
        system.debug('@@@@ getMessage: '+ex.getMessage());
    }
    
}