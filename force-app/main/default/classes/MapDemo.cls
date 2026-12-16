public class MapDemo {
    public static void mapMethodDemo(){
        Map<String, String> stringMap = new Map<String, String>{'United States' => 'Dollar', 'Japan' => 'Yen', 'India' => 'Rupee'};
        System.debug('Map : ' + stringMap);
        
        String currencydetails = stringMap.get('India');
        System.debug('currencydetails : ' + currencydetails);
        
        Map<string, String> stringMap2 = new Map<String, String>(stringMap);
        System.debug('stringMap2: ' + stringMap2);
        
        List<Account> accList = [SELECT Id, Name, Phone from Account Limit 3];
        System.debug('AccList: ' + accList);
        
        Map<Id, Sobject> accountMap = new Map<Id, Sobject>(accList);
        System.debug('AccountMap with sobject ' + accountMap);
        
        Map<Id, Account> accountMap1 = new Map<Id, Account>();
        accountMap1.putAll(accList);
        System.debug('AccountMap with account ' + accountMap1);
        
        Map<Id, Account> accIdMap = new Map<Id, Account>([SELECT Id, Name from Account Limit 2]);
        System.debug('accIdMap ' + accIdMap);
    }
}