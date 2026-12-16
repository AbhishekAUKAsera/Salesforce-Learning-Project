public class ContactTriggerHandler implements triggerInterface {
    Public static void beforeInsert(List<Sobject> newRecordsList){
        ContactTriggerHelper.checkduplicate((List<Contact>)newRecordsList);
    }
    
    Public static void afterInsert(List<Sobject> newRecordsList, Map<Id, sobject> newRecordsMap){
        List<Contact> contactList = (List<Contact>)newRecordsList;
        ContactTriggerHelper.UpdateCount(contactList);
    }
    
    Public static void beforeUpdate(Map<Id, sobject> newRecordsMap, Map<Id, sobject> oldRecordsMap){
        ContactTriggerHelper.checkduplicate((List<Contact>)newRecordsMap.values());
    }
    Public static void afterUpdate(Map<Id, sobject> newRecordsMap, Map<Id, sobject> oldRecordsMap){
        List<Contact> contactList = new List<Contact>();
        List<Contact> existingRecords = (List<contact>)newRecordsMap.values();
        for(Contact con : existingRecords){
            Contact oldContact = (contact)oldRecordsMap.get(con.Id);
            If(oldContact.AccountId != con.AccountId){
                contactList.add(con);
            }
        }
        ContactTriggerHelper.UpdateCount(contactList);
    }
    Public static void beforeDelete(List<Sobject> oldRecordsList, Map<Id, sobject> oldRecordsMap){
        
    }
    Public static void afterDelete(Map<Id, sobject> oldRecordsMap){
         List<Contact> contactList = (List<Contact>)oldRecordsMap.values();
         ContactTriggerHelper.UpdateCount(contactList);
        
    }
    Public static void afterUnDelete(List<Sobject> newRecordsList, Map<Id, sobject> newRecordsMap){
         List<Contact> contactList = (List<Contact>)newRecordsList;
        ContactTriggerHelper.UpdateCount(contactList);
        ContactTriggerHelper.checkduplicate(contactList);
    }
}