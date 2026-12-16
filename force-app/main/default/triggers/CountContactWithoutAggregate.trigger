trigger CountContactWithoutAggregate on Contact (after insert, after update, after delete, after undelete) {
    Set<Id> storeAccId = new Set<Id>();
     list<Account> lstAcct= new list<Account>();
    if(Trigger.isExecuting && Trigger.isAfter){
        if(Trigger.isDelete){
            for(Contact ct : Trigger.old){
                storeAccId.add(ct.Id);
            }
        }
        else{
            for(Contact ct:trigger.new){    
                storeAccId.add(ct.AccountId);   
            }
        }
        if(storeAccId.size() > 0){
            list<Account> lstAc = [Select id, (Select id from Contacts) from Account where id =:storeAccId];
            for(Account ac : lstAc){
                Integer contSize = (Integer)ac.Contacts.size();
                ac.Number_of_Contacts__c = contSize;
                lstAcct.add(ac);
            }
        }
        update lstAcct;
    }
}