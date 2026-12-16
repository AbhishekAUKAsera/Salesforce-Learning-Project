public class SampleClass {
    public static void someMethod(){
        List<Account> accounts = [SELECT Id, Name, AnnualRevenue, Active__c FROM Account];
        SobjectAccessDecision decision = Security.StripInaccessible(AccessType.READABLE, accounts);
        System.debug('Fields removed by stripInaccessible: '+decision.getRemovedFields());
        for (SObject acc : decision.getRecords()) {
            System.debug('Account: ' + acc);
        }
    }
}