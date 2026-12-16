public class ActionOnAccount {

    //This method is used in Call_Apex_Through_Record_Triggered_Flow
    @InvocableMethod
    public static List<String> returnAccountName(List<Id> ids){
        List<String> accountNames = new List<String>();
        
        for(Account acc : [SELECT Name FROM Account WHERE Id IN : ids]){
            accountNames.add(acc.Name);
        }
        return accountNames;
    }
}