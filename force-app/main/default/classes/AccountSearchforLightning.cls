public class AccountSearchforLightning {
    
    @AuraEnabled
    Public static List<Account> AcountList()
    {
        List<Account> lstAccount = [Select id, name, Phone, Rating, Industry from Account];
        return lstAccount;
    }
    
}