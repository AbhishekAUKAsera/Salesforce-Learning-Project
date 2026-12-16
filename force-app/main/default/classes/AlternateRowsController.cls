public class AlternateRowsController {
    
    public List<Account> lstAccounts {get; set;}
    
    public AlternateRowsController(){
        lstAccounts = [SELECT Name, AccountNumber, Website FROM Account ORDER BY CreatedDate DESC LIMIT 10];
    }
	
}