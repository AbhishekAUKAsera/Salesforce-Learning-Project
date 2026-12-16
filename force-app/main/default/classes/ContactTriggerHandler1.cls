public class ContactTriggerHandler1 {
    public static void handleAfterInsert(Map<Id, Contact> newRecordsMap){
       ContactTriggerHelper.countContact(newRecordsMap);
    }
    public static void handleAfterUndelete(Map<Id, Contact> newRecordsMap){
       ContactTriggerHelper.countContact(newRecordsMap);
    }
    public static void handleAfterDelete(Map<Id, Contact> oldRecordsMap){
        ContactTriggerHelper.countContact(oldRecordsMap);
    }
    public static void handleAfterUpdate(Map<Id, Contact> oldRecordsMap, Map<Id, Contact> newRecordsMap){
        /*
        * Key - RecordId
        * value - Record 
        * KeySet() - Set<Key> = Set<Id>  
        * values() = List<Value> = List<Contact>
        */
        Set<Id> accountIdsSet = new Set<Id>();
        for(Contact newContact : newRecordsMap.values()){
            Contact oldRecord = oldRecordsMap.get(newContact.Id);
            if(oldRecord.AccountId != newContact.AccountId){
                accountIdsSet.add(oldRecord.AccountId);
                accountIdsSet.add(newContact.AccountId);
            }
        }
        List<AggregateResult> aggregateList = [SELECT count(id) totalContact, AccountId FROM Contact WHERE AccountId IN :AccountIdsSet group by AccountId];
        System.debug('aggregateList ' + aggregateList);
        List<Account> AccountListToUpdate = new List<Account>();
        for(AggregateResult ag : aggregateList){
            String accountId = (String)ag.get('AccountId');
//in case alias is not given then Integer totalContact = (Integer)ag.get('expr0');
            Integer totalContact = (Integer)ag.get('totalContact');
            
            Account accountRecord = new Account();
            accountRecord.Id = accountId;
            accountRecord.Number_of_Contacts__c = totalContact;
            AccountListToUpdate.add(accountRecord);
        }
        update AccountListToUpdate;
    }
}