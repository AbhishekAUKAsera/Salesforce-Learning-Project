public with sharing class ImperativeDemoClassBySalesforceNoob {
   
    @AuraEnabled
    public static List<Player__c>  getPlayerList(){
       List<Player__c> PlayersList = [SELECT CreatedById, CreatedBy.Name, Email__c, Football_club__c,
       Goals__c, LastModifiedById, LastModifiedBy.Name, OwnerId, Owner.Name, Name from Player__c];
        
       return PlayersList;
    }
}