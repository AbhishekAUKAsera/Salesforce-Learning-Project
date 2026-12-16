public with sharing class RefreshController {
    @AuraEnabled
    public static List<Account> getAccountByRating(Id accountId){
        return [Select Id, Rating from Account where Id =: accountId];
    }
}