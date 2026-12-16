public with sharing class wrapperTable {
    public wrapperTable() {

    }
    @AuraEnabled(cacheable=true)
    public static String getAccounts(){
        Integer rowIndex = 0;
        List<AccountWrap> accWrapList = new List<AccountWrap>();
        try{
            List<Account> accList = [Select id, Name, Phone from Account Limit 10];
            for(Account acc : accList){
                accWrapList.add(new AccountWrap(acc.Id, acc.Name, acc.Phone, rowIndex));
                rowIndex++;
            }
            return JSON.serialize(accWrapList);
        }
        catch(Exception e){
            throw new AuraHandledException(e.getMessage());
        }

    }
    Public class AccountWrap{
        public String Id;
        public String AccountName;
        public String Phone;
        public Boolean isSelected;
        public Integer index;

        public AccountWrap(String Id, String AccountName, String Phone, Integer index){
            this.Id = Id;
            this.AccountName = AccountName;
            this.Phone = Phone;
            this.isSelected = false;
            this.index = index;
        }
    }
}