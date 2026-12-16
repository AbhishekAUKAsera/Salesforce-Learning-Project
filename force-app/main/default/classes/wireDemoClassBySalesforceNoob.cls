public class wireDemoClassBySalesforceNoob {
	@AuraEnabled(cacheable=true)
    public static List<Football_club__c> getFootballClubList(){
        List<Football_club__c> FcList = [SELECT Id, Captain__c, captain__r.name, Name, League__c, Nation_Of_Club__c from Football_club__c];
        return FcList;
    }
}