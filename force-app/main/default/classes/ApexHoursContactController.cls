public class ApexHoursContactController {
    
    @AuraEnabled
    Public static List<Contact> getContacts(String recordId){
        List<Contact> lstContacts = [Select Id, Name, Phone, Email from Contact where AccountId =: recordId];
        return lstContacts;
    }

}