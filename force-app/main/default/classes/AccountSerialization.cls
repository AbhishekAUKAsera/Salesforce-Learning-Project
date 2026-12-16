public class AccountSerialization {

    @AuraEnabled(cacheable=true)
    public static String getAccounts(){
        List<Account> Accounts = [SELECT Id, Name, Industry FROM Account LIMIT 1];
        
        //Serializing the List of Accounts to JSON
        String jsonResponse = JSON.serialize(Accounts);
        System.debug('Serialized JSON ' + jsonResponse);
        
        AccountDeserialization.saveAccounts(jsonResponse);
        return jsonResponse;
    }
    /*
           [
              {
                "attributes": {
                  "type": "Account",
                  "url": "/services/data/v62.0/sobjects/Account/001J1000008E6tZIAS"
                },
                "Id": "001J1000008E6tZIAS",
                "Name": "Acme Corporation",
                "Industry": "Manufacturing",
                "RecordTypeId": "0125g000001vDWWAA2"
              }
           ]
     */
    
}