public class TestUtility {
    
    public static Account prepareAccount(String Name){	
        Account acc = new Account(Name = Name, Description='Account with setup method', phone='9835270122', fax='2369081112');
        return acc;
    }
    public static List<Account> prepareAccount(String Name, integer no){	
        List<Account> accountList = new List<Account>();
        for(integer i = 0; i < no; i++){
            Account acc = new Account(Name = Name + ' ' + String.valueOf(i), Description='Account With setup method');
        }
        return accountList;
    }
    public static Contact prepareContact(String AccountId, String FirstName, String LastName, String Email){
        Contact con = new Contact(FirstName=FirstName, LastName=LastName, AccountId=AccountId, Email=Email);
        return con; 
    }
    public static List<Contact> prepareContact(String AccountId, String FirstName, String LastName, Integer no){
        List<contact> lstContact = new List<Contact>();
        for(integer i = 0; i < no; i++){
            Contact con = new Contact(FirstName=FirstName, LastName=LastName + '' + String.valueOf(i), AccountId=AccountId, 
                                      Email='abhik'+String.valueOf(i) + '@gmail.com');
            lstContact.add(con); 
        } 
        return lstContact;  
    }
    
    public static List<Account> createAccountRecords(String Name, Integer Count, Boolean isInsert){
        List<Account> accList = new List<Account>();
        
        for(Integer i=0; i<Count; i++){
            Account acc = new Account();
            acc.Name = Name + i;
            accList.add(acc);
        }
        if(isInsert){
            insert accList;
        }
        return accList;
    }
    
    
    
}