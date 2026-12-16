public class AccountRecord {
    public static Id insertAccount(String name, String rating, String active){
        Account acc = new Account();
        acc.Name = name;
        acc.Rating = rating;
        acc.Active__c = active;
     
        insert acc;
        return acc.Id;
    }
    public static void insertContact(){
        Id accId;
        accId = insertAccount('Yuvi-yuvraj', 'Hot', 'Yes');
        Contact con = new Contact(FirstName='utorrent', LastName='Padma bhushan');
        con.AccountId = accId;
        insert con;
    }
    public static void insertAccountWithConAndOpp(String name, String rating, String active){
        Account acc = new Account();
        acc.Name = name;
        acc.Rating = rating;
        acc.Active__c = active;
        
        insert acc;
        
        contact con = new Contact(FirstName='Snuday', LastName='Symonds');
        con.AccountId = acc.Id;
        insert con;
        
        Opportunity opp = new Opportunity();
        opp.Name = 'Sanjay gupta tech school opp';
        opp.CloseDate = System.today();
        opp.StageName = 'Prospecting';
        opp.AccountId = acc.Id;
        
        insert opp;
        
    }
}