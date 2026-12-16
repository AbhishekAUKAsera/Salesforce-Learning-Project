public with sharing class FetchOpportunityList {
  @AuraEnabled(cacheable=true)
  public static List<Opportunity> listOppLwc() {
    return [SELECT Id, Name, Amount FROM Opportunity LIMIT 100];
  }
}