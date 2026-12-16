public with sharing class AccountWrapper {
    @AuraEnabled
    public String Name{get;set;}

    @AuraEnabled
    public integer NumberOfEmployees{get;set;}

    @AuraEnabled
    public List<contact> contacts{get;set;}
}