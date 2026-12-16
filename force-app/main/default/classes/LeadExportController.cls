public with sharing class LeadExportController {

  @AuraEnabled(cacheable=true)
  public static List<Lead> getLeadData() {
    return [SELECT Id, Name, Company, Email, MobilePhone FROM Lead LIMIT 2000];
  }
}