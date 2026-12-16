/*
 Map<String, Object> acctBinds = new Map<String, Object>{'acctName' => 'Acme Corporation'};
List<Account> accts = Database.queryWithBinds('SELECT Id, Name, Rating, Industry FROM Account WHERE Name = :acctName', acctBinds, AccessLevel.USER_MODE);
if(accts.size() > 0){
    System.debug(accts);
}
 */

public class SOQLDemo {

    public void searchAccount(String accountName){
        String likeParam = '%' + accountName + '%';
        List<Account> accountList = [SELECT Id, Name FROM Account WHERE Name Like : likeparam];
        System.debug('accountList ' + accountList);
    }
    public static void query(String objectApiName, String fieldsToReturn, Integer limitCount, String filterCondition, Map<String, object> variableBinds){
        String queryString = 'SELECT ' + fieldsToReturn + ' FROM '+ objectApiName + ' WHERE ' + filterCondition + ' LIMIT ' + limitCount;
        System.debug(queryString);
        
        List<Sobject> lstRecords = Database.query(queryString);
         System.debug('List of Records: ' + lstRecords);
        
        List<Sobject> records = Database.queryWithBinds(queryString, variableBinds, AccessLevel.USER_MODE);
        System.debug('Query Execution: ' + records);
        
        Map<String, Object> acctBinds = new Map<String, Object>{'acctName' => 'Acme Corporation'};
        List<Sobject> recordsbinds = Database.queryWithBinds('SELECT Id, Name FROM Account WHERE Name=:acctName', acctBinds, AccessLevel.USER_MODE);
        System.debug('Query With Bind Execution: ' + recordsbinds);
        
        
    }
}