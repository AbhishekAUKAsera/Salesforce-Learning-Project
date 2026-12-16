public with sharing class ProcessSelectedAccounts {
    public ProcessSelectedAccounts() {

    }
    @InvocableMethod(label='ExistingAccounts' description='processing Existing Accounts' category='Account')
    public static List<Results> prepareList(List<Requests> requestList){
        List<String> accountIdList = new List<String>();
        List<Results> responseWrapper = new List<Results>();
        System.debug('requestList ' + requestList);
        if(requestList.size()>0 && requestList[0].contactRecord!=null && requestList[0].contactRecord.Selected_Account_Ids__c!=null){
            String existingAccountIds = requestList[0].contactRecord.Selected_Account_Ids__c;
            System.debug('existingAccountIds ' + existingAccountIds);
            existingAccountIds = existingAccountIds.removeEnd(',');
            System.debug('existingAccountIds with removeEnd ' + existingAccountIds);
            accountIdList.addAll(existingAccountIds.split(','));
            System.debug('accountIdList ' + accountIdList);
            Results response = new Results();
            response.existingAccountIds = accountIdList;

            responseWrapper.add(response);
        }
        return responseWrapper;
    }
    public class Requests{
        @InvocableVariable(label='Record for Input' description='this variable is to input the Record')
        public contact contactRecord;
    }
    public class Results{
        @InvocableVariable(label='Record for Output' description='this variable is to output the Record')
        public List<String> existingAccountIds;
    }
}