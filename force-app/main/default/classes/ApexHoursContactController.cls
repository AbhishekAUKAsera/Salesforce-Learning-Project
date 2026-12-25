public class ApexHoursContactController {
    
    @AuraEnabled
    Public static List<Contact> getContacts(String recordId){
        List<Contact> lstContacts = [SELECT Id, Name, Phone, Email, Title FROM Contact WHERE AccountId =: recordId];
        return lstContacts;
    }

}