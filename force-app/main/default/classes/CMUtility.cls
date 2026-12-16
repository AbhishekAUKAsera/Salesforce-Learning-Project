public class CMUtility {
    
    Public static void fieldsMethod(){
        List<Account> accountList = [Select Fields(Standard), Active__c from Account Limit 200];
        System.debug('AccountList ' + accountList);
    }
    
    Public static void beforeSpring21(){
        List<ConnectedApp_Enabler__mdt> enabler = [Select id, masterlabel, DeveloperName, QualifiedApiName, ConnectedApp__c, Users__c
                                                  from ConnectedApp_Enabler__mdt];
        System.debug('Enabler ' + enabler);
    }
    Public static void getAll(){
        Map<string, ConnectedApp_Enabler__mdt> allRecordMap = ConnectedApp_Enabler__mdt.getAll();
        System.debug('allRecordMap \n ' + allRecordMap);
    }
    Public static void getInstance(String recordId){
       // recordId = 'm025g000000mhfOAAQ';
        ConnectedApp_Enabler__mdt record = ConnectedApp_Enabler__mdt.getInstance(recordId);
        System.debug('record \n ' + record);
    }
    Public static void getInstanceByDeveloperName(String label){
       // recordId = 'm025g000000mhfOAAQ';
        ConnectedApp_Enabler__mdt record = ConnectedApp_Enabler__mdt.getInstance(label);
        System.debug('record \n ' + record);
    }

}