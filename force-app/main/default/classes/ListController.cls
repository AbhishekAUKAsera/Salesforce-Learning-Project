public with sharing class ListController {
    @AuraEnabled
    public static ListController.ListControllerWrapper getSObjects(String strSObjectName, String strFieldSetName)
    {
        // This method will return the wrapper which has list of records and list of columns.
        List<ListController.FieldSetWrapper> lstFieldSets = new List<ListController.FieldSetWrapper>();
        List<SObject> lstSObjectRecords = new List<SObject>();
        ListController.ListControllerWrapper lstWrapperToReturn = new ListController.ListControllerWrapper();
        
        // Getting the list of fields to display using field set name.
        Map<String, Schema.SObjectType> mapGlobalDescribe = Schema.getGlobalDescribe();
        System.debug('Map<String, Schema.SObjectType> ' + mapGlobalDescribe);
        Schema.SObjectType objSobjectType = mapGlobalDescribe.get(strSObjectName);
        Schema.DescribeSObjectResult objdsr = objSobjectType.getDescribe();
        Schema.FieldSet objFieldSet = objdsr.fieldSets.getMap().get(strFieldSetName);
        System.debug('Schema.FieldSet ' + objFieldSet);
        
        // Creating dynamic SOQL query to fetch the records.
        String strQuery = 'SELECT ';
        for(Schema.FieldSetMember objSetMember : objFieldSet.getFields()) {
            strQuery += objSetMember.getFieldPath() + ', ';
            ListController.FieldSetWrapper objField = new ListController.FieldSetWrapper();
            objField.strLabel = objSetMember.getLabel();
            System.debug('objField.strLabel ' + objField.strLabel);
            objField.strName = objSetMember.getFieldPath();
            System.debug('objField.strName ' + objField.strName);
            lstFieldSets.add(objField);
        }
        System.debug('lstFieldSets ' + lstFieldSets);
        strQuery += 'Id';
        strQuery += ' FROM ' +strSObjectName;
        lstSobjectRecords = Database.query(strQuery);
        System.debug('lstSobjectRecords ' + lstSobjectRecords);
        
        // Creating instance of wrapper to return.
        lstWrapperToReturn.lstSObjectRecords = lstSObjectRecords;
        lstWrapperToReturn.lstFieldSets = lstFieldSets;
        return lstWrapperToReturn;

    }

    Public class ListControllerWrapper
    {
        @AuraEnabled Public List<Sobject> lstSobjectRecords;
        @AuraEnabled public List<ListController.FieldSetWrapper> lstFieldSets;
    }

    public class FieldSetWrapper 
    {
        @AuraEnabled public String strLabel;
        @AuraEnabled public String strName;
    }
}