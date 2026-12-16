public class AccountShareHandler {
	@InvocableMethod(Label='Share Account Record' Description='This method will share the Account Record to specific User.')
    public static void AfterInsert(List<Account> lstAccounts){
        if(!lstAccounts.isEmpty()){
            List<AccountShare> shareAccountRecords = new List<AccountShare>();
            for(Account acc : lstAccounts){
                if(acc.Shared_Record_To_User__c != null){
                    AccountShare accshare = new AccountShare();
                    accShare.accountId = acc.Id;
                    accShare.UserOrGroupId = acc.Shared_Record_To_User__c;
                    accShare.RowCause = 'Manual';
                    accshare.OpportunityAccessLevel = 'READ';
                    accShare.CaseAccessLevel = 'READ';
                    
                    if(acc.AnnualRevenue >= 5000000)
                        accShare.AccountAccessLevel = 'EDIT';
                    else
                        accShare.AccountAccessLevel = 'READ';
                    
                    shareAccountRecords.add(accShare);
                }
            }
            if(!shareAccountRecords.isEmpty()){
                insert shareAccountRecords;
            }
        }
    }
}