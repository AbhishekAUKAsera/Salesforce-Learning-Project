public with sharing class LwcMapIterationController {
    @AuraEnabled(cacheable=true)
    Public static Map<String, String> fetchMapData()
    {
        Map<String, String> mapOppAccount = new Map<String, String>();
        for(Opportunity opp : [Select Id, Account.Name, Name from Opportunity Limit 5])
        {
            mapOppAccount.put(opp.Name, opp.Account.Name);
        }
        return mapOppAccount;
    }
}