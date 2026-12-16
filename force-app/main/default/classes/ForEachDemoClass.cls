public with sharing class ForEachDemoClass {
    
    @AuraEnabled(cacheable=true)
    public static List<Player__c> getPlayerList(){
        List<Player__c> lstPlayer = [SELECT Id, Name, Email__c, Football_club__c, Goals__c, OwnerId, Owner.Name, LastModifiedById, 
        LastModifiedBy.Name, CreatedById, CreatedBy.Name  FROM Player__c];

        return lstPlayer;
    }
}