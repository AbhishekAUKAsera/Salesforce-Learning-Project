public with sharing class DynamicLWCDataTableController {
    @AuraEnabled(cacheable=true)
    Public static DataTableResponse GetWrapperOfSObjectFieldColumnActionValues(String TableName)
    {
        List<DataTableColumns> lstDataColumns  = new List<DataTableColumns>();
        List<Sobject> lstDataTableData         = new List<Sobject>();
        List<String> columnList                = new List<String>();
        List<String> fieldApiNameList          = new List<String>();

        Dynamic_Table_DataTable__mdt TableComponentMetadata = [Select id, DeveloperName, Field_Value__c, Header_Value__c, Query__c,
        Table_Title__c from Dynamic_Table_DataTable__mdt WHERE DeveloperName =: TableName];

        if(TableComponentMetadata.Header_Value__c != null)
        {
            columnList = TableComponentMetadata.Header_Value__c.split(',');
        }
        if(TableComponentMetadata.Field_Value__c != null)
        {
            fieldApiNameList = TableComponentMetadata.Field_Value__c.split(',');
        }
        for(integer i = 0; i < columnList.size(); i++)
        {   
            DataTableColumns datacolumns = new DataTableColumns( columnList[i].trim() , 
                                                                    fieldAPINameList[i].substringBefore(':').trim(), 
                                                                    fieldAPINameList[i].substringAfter(':').trim());   
            lstDataColumns.add(datacolumns);
        }
        for(sobject SobjectItem : Database.query(TableComponentMetadata.Query__c))
        {
            lstDataTableData.add(SobjectItem);
        }
        DataTableResponse finalWrapper   = new DataTableResponse();
        finalWrapper.TableTitle          = TableComponentMetadata.Table_Title__c;
        finalWrapper.lstDataTableColumns = lstDataColumns;
        finalWrapper.lstDataTableData    = lstDataTableData;
        return finalWrapper;
    }

    Public class DataTableColumns {
        @AuraEnabled
        Public String label {get;set;}
        @AuraEnabled
        public string fieldName {get;set;}
        @AuraEnabled
        Public String type {get;set;}

        Public DataTableColumns(String label, String fieldName, String type)
        {
            this.label = label;
            this.fieldName = fieldName;
            this.type = type;
        }
    }

    Public class DataTableResponse{
        @AuraEnabled
        Public List<DataTableColumns> lstDataTableColumns {get;set;}
        @AuraEnabled
        Public List<Sobject> lstDataTableData {get;set;}
        @AuraEnabled
        Public String TableTitle {get;set;}
    }

}