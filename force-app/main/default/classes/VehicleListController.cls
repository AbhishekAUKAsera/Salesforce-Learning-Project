public with sharing class VehicleListController {
    @AuraEnabled
    public static List<Book__c> getBookList() {//Fetch data
        return [SELECT Id, Name, Price__c, Author__c, Author__r.Name,  CreatedById, CreatedBy.Name, LastModifiedById
         FROM Book__c];
    }   
}