public class SOQLTutorial {
    
    //There is one more class for the same MyDemo
    public void SoqlMethod(){
        Contact con = [SELECT Id, FirstName, LastName, Phone, Account.Phone from Contact WHERE firstName = 'Douglas' AND 
                       lastName='Adams'];
        
        con.Phone = '123456';
        con.Account.Phone = '1111';
        
        update con;
        update con.Account;
        
        Integer AccountWithNorthCount = [SELECT count() from Account where Name Like '%Northern%'];
        system.debug('AccountWithNorthCount ' + AccountWithNorthCount);
        
        Integer ContactCount = [SELECT Count() from Contact];
        System.debug('ContactCount ' + ContactCount);
        
        List<Account> lstStartAccount = [SELECT id, Name FROM Account WHERE Name Like 'Test%'];
        if(!lstStartAccount.isEmpty()){
            System.debug(lstStartAccount);
        }
        
        List<beer_order__C> beerorderlist = [SELECT Id, Name, Order_Amount__c, Ordered_By__c, Ordered_Quantity__c, beer__c, Beer__r.Name from Beer_order__c];
        
        if(!beerorderlist.isEmpty()){
            System.debug('beerorderList ' + beerorderlist);
            for(beer_order__c b : beerorderlist){
                System.debug(b.beer__c);
                system.debug(b.beer__r.Name);
            }
        }
        
        for(Contact conty : [SELECT id, name, Accountid, account.name from contact]){
            system.debug(conty.Account.Name);
        }
        
//Querying Multiselect Picklist: SELECT Id, MSP1__c FROM CustObj__c WHERE MSP1__c = 'AAA;BBB'
        
    }
    
    public static void getSoqlData(){
        Integer i = [SELECT Count() from Account where Rating = 'Hot'];
        System.debug('i ' + i);
        
        Account accList = [SELECT Id, Name from Account where Name = 'AB Devilliers' Limit 1];
        
        String name  = AccList.name;
        String id = AccList.Id;
        System.debug('Name  ' + name);
        System.debug('id  ' + id);
        
        List<Contact> contactList = [SELECT Id, Name from Contact where Id = '0035g00000aIJvoAAG'];
        
    }
    
    public static void getDynamicQuery(String ObjectName, String field1, String field2){
        List<Sobject> dynamicList = Database.query('SELECT ' + field1 + ',' + field2 + ' From ' + ObjectName);
        System.debug('DYNAMIC LIST: ' + dynamicList);
    }
}