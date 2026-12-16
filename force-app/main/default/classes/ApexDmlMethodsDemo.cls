public class ApexDmlMethodsDemo {
    public static void insertDml(){
        
        List<Account> accountList = new List<Account>();
        System.debug('AccountLIST: ' + accountList);
        
        Account accountObject = new Account();
        	accountObject.Name = 'A royal first: Australia celebrates Princess Mary\'s historic rise to be queen consort in Denmark ';
        accountList.add(accountObject);
        
        System.debug('accountList: ' + accountList);
        if(!accountList.isEmpty()){
            insert accountList;
            System.debug('accountList: ' + accountList[0].Id);	
            insertRelatedContact(accountList[0].Id);
        }  
    }
    public static void insertRelatedContact(String AccountIds){
       System.debug('AccountId from Above Method: ' + AccountIds);
        Contact con = new Contact(FirstName='Minato', LastName='Namikaze', Phone='9860016435', AccountId=AccountIds);
        insert con;
    }
    public static void updateRelatedRecord(){
        Contact con = [SELECT id, AccountId, Account.Industry from Contact where id='0035g000019x407AAA'];
        con.Phone = '5679000812';
        con.Account.Industry = 'Government';
        
        update con;
        update con.Account;
    }
    public static void upsertDml(){
		List<Account> AccountList  = new List<Account>();
		Account accountobject1 = new Account();
		accountObject1.Name = 'China respects sovereignty of Maldives: President Mohamed Muizzu says amid row with India';
        accountObject1.Rating = 'Hot';
        accountObject1.AccountNumber = '12390078';
        accountObject1.AccountSource = 'Partner Referral';	
        accountObject1.BillingCity = 'Tohoku-machi Kamikita-gun';
        accountObject1.BillingCountry = 'Japan';
        accountObject1.BillingStreet = '264-1292, Takamori';
        accountObject1.AccountSource = 'Purchased List';
        
        Account accObject2 = [SELECT Id, Name from Account where id = '0015g00000YqZ4mAAF'];
        accObject2.Name = 'Interference in internal affairs';
        accObject2.Rating = 'Hot';
        accObject2.AccountNumber = 'Wd35690RT';
        accObject2.Balance__c = 234560.00;
        accObject2.BillingCity = 'Buenos Aires';
        accObject2.BillingCountry = 'Australia';
        accObject2.BillingStreet = 'Argentina. 18. Cairns, Queensland';
        accObject2.AccountSource = 'Purchased List';
        
        AccountList.add(accountObject1);
        AccountList.add(accObject2);
        
        if(!AccountList.isEmpty()){
            Upsert AccountList;
        }   
    }
    public static void mergeDml(){
        Account masterAccount = [SELECT Id, Name from Account where Name = 'M. G. Ramachandran'];
        Account mergeAccount = [SELECT Id, Name from Account where Name = 'My Bluetooth HeadPhones'];
        
        merge mergeAccount masterAccount;
    }
}