public with sharing class assignClubCaptain {
    
    //Based on Football club fetching Player Details..
    @AuraEnabled
    public static List<Player__c> getPlayerList(Id FootballClubId){
        List<Player__c> lstPlayer = [SELECT Id, Name, Goals__c, Email__c, Football_club__c, Football_club__r.Name  from Player__c
            where Football_club__c=:FootballClubId];
        
       if(!lstPlayer.isEmpty()){
            return lstPlayer;
       }
       return null;
    }
    @AuraEnabled
    public static Boolean assignClubCaptain(Id lwcRowId){
            List<Football_club__c> clubList = new List<Football_club__c>();

            List<Player__c> playerListForAssignment = [SELECT Id, Name, Football_club__c from Player__c 
            where Id =: lwcRowId];

            if(!playerListForAssignment.isEmpty()){
                for(Player__c playerobj : playerListForAssignment){
                    Football_club__c clubObj = new Football_club__c();
                    clubobj.Id = playerobj.Football_club__c;
                    clubobj.Captain__c = playerobj.Id;

                    clubList.add(clubobj);
                }
            }
            if(!clubList.isEmpty()){
                upsert clubList;
                return true;
            }
        return false;
    }
}