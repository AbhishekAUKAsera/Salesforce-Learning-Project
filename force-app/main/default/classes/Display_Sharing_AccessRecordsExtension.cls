public with sharing class Display_Sharing_AccessRecordsExtension {
    
    Public List<Account> lstAccount{get;set;}
    Public Accountshare sharedAccount {get;set;}
    public Display_Sharing_AccessRecordsExtension(ApexPages.StandardController controller) 
    {
         lstAccount = new List<Account>();
         lstAccount = [Select id, name, Rating, Industry From Account];
         sharedAccount = [SELECT Id, UserOrGroupId, AccountId, AccountAccessLevel, RowCause FROM Accountshare WHERE UserOrGroupId = '0055g00000Dz4dg' and RowCause='Manual'];
    }

}