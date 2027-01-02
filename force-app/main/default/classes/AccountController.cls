public with sharing class AccountController {
    Public boolean accDisplay{get;set;}
    Public String accountId;
    Public Account accobj;

    @AuraEnabled(cacheable=true)
    Public static List<Account> getAccountRecordsList()
    {
        return [Select Id, Name, type, Phone, Rating, Industry, Description, Active__c, AnnualRevenue from Account limit 10];
    }
    @AuraEnabled(cacheable=true)
    public static List<DataSet> getAllAccountsByRating()
    {
        List<AggregateResult> result = [Select count(Id)cnt, Rating from Account group by Rating limit 10];
        List<DataSet> dataset = new List<DataSet>();

        for(AggregateResult ar : result)
        {
            String status = (String)ar.get('Rating');
            Integer Total = (Integer)ar.get('cnt');

            dataset.add(new DataSet(status, Total));
        }
        System.debug('dataSet' + dataset);
        return dataset;
    }
    @AuraEnabled(cacheable=true)
    public static List<Account> getAccounts()
    {
        return [select Id, Name, Type, Phone, Industry, Website, Rating, Active__c From Account limit 10];
    }

    Public PageReference retrieveAccountDetail()
    {
        accDisplay = false;
        if(accountId != null)
        {
            accobj = [Select id, Name, Type, Phone, AnnualRevenue, Industry, Website from Account];
            accDisplay = true;
        }
        return null;
    }

    Public class DataSet
    {
        Public DataSet(String label, Integer count)
        {
            this.label = label;
            this.count = count;
        }
        @AuraEnabled
        Public String label{get;set;}
        @AuraEnabled
        public Integer count{get;set;}
        
    }
    @AuraEnabled(cacheable=true)
    public static List<Account> searchRecords(String AccountName, string industryVal){
        List<Account> lstAccount = new List<Account>();
        String query = 'Select id, Name, Industry, Phone, AnnualRevenue, Website from Account where ';
        if(String.isNotblank(AccountName)) {
            query = query + ' Name Like \'%' + AccountName + '%\' ';
        } 
        if(String.isNotBlank(industryVal)){
            query = query + ' or Industry LIKE \'%'  + industryVal + '%\' ';
        }
        query = query + 'LIMIT 10';
        lstAccount = Database.query(query);
        return lstAccount;
    }
    @AuraEnabled(cacheable=true)
    public static List<Account> findAccounts(String searchKey) {
        String key = '%' + searchKey + '%';
        return [SELECT Id, Name, AccountNumber FROM Account WHERE Name LIKE:key limit 10];
    }

    @AuraEnabled(cacheable=true)
    public static List<Account> fetchAccountAndRelatedContacts(String searchKey) {
        string AccountName = '%'+searchKey + '%';
        return [SELECT Account.Name, Account.Phone, Account.AccountNumber,(SELECT Contact.FirstName, Contact.LastName FROM Account.contacts) 
                FROM Account where Account.Name Like:AccountName];
    }

    @AuraEnabled(cacheable=true)
    public static List<Account> searchAccountNameMethod (String accStrName, String accStrPhone, String accStrWebsite, String accStrIndustry, String accStrDescription)
    {
        String keyNameString = '%' +  accStrName + '%';
        return [Select Id, Name, Phone, Website, Industry, Description From Account Where Name like:keyNameString];
    }

    @AuraEnabled (cacheable=true)
    public static List<Account> getAccountLocations()
    {
        return [SELECT Id, Name, BillingStreet, BillingCity, BillingState, BillingPostalCode, BillingCountry FROM Account];
    }

    @AuraEnabled
    public static list<Account> fetchAccounts(){
        return [SELECT Id, Name, Type, Phone FROM Account LIMIT 10];
    }

    @AuraEnabled
    public static void createAccounts(List<Account> accounts) {
        system.debug('accounts' + accounts);
        if(!accounts.isEmpty())
        {
            insert accounts;
            
            for(Account act:accounts)
            {
                //Contact Creation logic
                //or other logic
            }
        }
    }
    
    @AuraEnabled
    public static List<String> getPickList(String objectName, String fieldName) {
        List<String> values = new List<String>();
    
        // Validate inputs
        if (String.isBlank(objectName) || String.isBlank(fieldName)) {
            throw new AuraHandledException('objectName and fieldName must not be blank');
        }
        
        // Describe the object
        Schema.DescribeSObjectResult objectDescribe = Schema.describeSObjects(new List<String>{objectName}).get(0);
        if (objectDescribe == null) {
            throw new AuraHandledException('Object not found: ' + objectName);
        }
        
        // Get the field from the describe result
        Schema.SObjectField field = objectDescribe.fields.getMap().get(fieldName);
        if (field == null) {
            throw new AuraHandledException('Field not found: ' + fieldName + ' on object ' + objectName);
        }
        
        // Get picklist values
        Schema.DescribeFieldResult fieldDescribe = field.getDescribe();
        for (Schema.PicklistEntry entry : fieldDescribe.getPicklistValues()) {
            if (entry.isActive()) {
                values.add(entry.getValue());
            }
        }
        
        return values;
    }

    @AuraEnabled(cacheable=true)
    public static List<Account> getAccList(){
        return [SELECT Id, Name, Phone FROM ACCOUNT ORDER BY CreatedDate desc Limit 10];
    }
    @AuraEnabled(cacheable=true)
    public static List<Account> findAccList(String keyword){
        String key='%'+keyword+'%';
        return [SELECT Id, Name,Phone FROM ACCOUNT WHERE Name LIKE:key ORDER BY CreatedDate desc Limit 10];
    }
    @AuraEnabled(cacheable=true)
    public static Account getSingleAccount(){
        return [SELECT Id, Name, Phone FROM ACCOUNT ORDER BY CreatedDate desc Limit 1];
    }
    @AuraEnabled(cacheable=true)
    public static List<Account> getAccountList(){
        return [SELECT Id, Name, Phone FROM Account ORDER BY Name];
    }
    public static Account getAccountByName(String accname){
        return [SELECT id, Name, Phone from Account where Name =: accname LIMIT 1];
    }
  /*
  @AuraEnabled(cacheable=true)
  public static List<Account> getAccounts() {
    return [SELECT Id, Name, Industry, Phone FROM Account LIMIT 10];
  }*/
  @AuraEnabled
  public static void updateAccounts(List<Account> accountList) {
      update accountList;
  }
  @AuraEnabled(cacheable=true)
    public static List<String> fetchPicklistValues(String objectName, String fieldName) {
        List<String> picklistValues = new List<String>();
        Schema.SObjectType sObjectType = Schema.getGlobalDescribe().get(objectName);
        Schema.DescribeSObjectResult describeSObjectResult = sObjectType.getDescribe();
        Schema.DescribeFieldResult describeFieldResult = describeSObjectResult.fields.getMap().get(fieldName).getDescribe();
 
        for (Schema.PicklistEntry picklistEntry : describeFieldResult.getPicklistValues()) {
            picklistValues.add(picklistEntry.getValue());
        }
 
        return picklistValues;
    }
 
    @AuraEnabled(cacheable=true)
    public static String getFieldType(String objectName, String fieldName) {
        Map<String, Schema.SObjectType> schemaMap = Schema.getGlobalDescribe();
        Schema.SObjectType objectSchema = schemaMap.get(objectName);
        Schema.DescribeSObjectResult describe = objectSchema.getDescribe();
        Map<String, Schema.SObjectField> fieldMap = describe.fields.getMap();
        Schema.DescribeFieldResult fieldDescribe = fieldMap.get(fieldName).getDescribe();
        return fieldDescribe.getType().name();
    }
}