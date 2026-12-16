public with sharing class ContactController1 {
    @AuraEnabled(cacheable=true)
    public static List<Contact> getContactList(){
        return [Select id, Name, Title, Phone, Email from Contact];
    }

    @AuraEnabled(cacheable=true)
    public static List<Contact> findContacts(String searchKey){
        String key = '%' + searchKey + '%';
        return [Select id, Name, Title, Phone, Email from Contact where Name like : key];
    }

    @AuraEnabled(cacheable=true)
    public static Contact getSingleContact(){
        return [Select id, name, Title, Phone, Email from Contact LIMIT 1];
    }

    @AuraEnabled(cacheable=true)
    public static List<Opportunity> getOpptyOverAmount(Decimal amount) {
        return [SELECT Id, Name, Amount, StageName, CloseDate FROM Opportunity WHERE Amount > :amount];
    }

    @AuraEnabled
    public static void updateOpptyStage(Decimal amount, String stage) {
        for (List<Opportunity> oppts:
            [SELECT Id, Name, Amount, StageName, CloseDate FROM Opportunity WHERE Amount > :amount]) {
                for(Opportunity o : oppts) {
                    o.StageName = stage;
                }
                update oppts;
            }
            return;
    }
}