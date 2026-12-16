public with sharing class PujaApexClass {
    @AuraEnabled(cacheable=true)
    Public Static List<Map<String, String>> getPicklistFieldValues(String ObjectName, String strPicklistField)
    {
        Schema.SObjectType objSobjectType = Schema.getGlobalDescribe().get(ObjectName);
        Schema.DescribeSObjectResult objDescribeSobject = objSobjectType.getDescribe();
        Map<String, Schema.SObjectField> mapFields = objDescribeSobject.fields.getMap();
        List<Schema.PicklistEntry> lstPickListValues = mapFields.get(strPicklistField).getDescribe().getPickListValues();
        List<Map<String, String>> PicklistFieldValuesListofMap = new List<Map<String, String>>();
        
        for (Schema.PicklistEntry objPickList : lstPickListValues) {
            Map<String, String> PicklistFieldValues = new Map<String, String>();
            String label = objPickList.getLabel();
            string name = objPickList.getValue();
            PicklistFieldValues.put('label', label);
            PicklistFieldValues.put('value', name);
            PicklistFieldValuesListofMap.add(PicklistFieldValues);
        } 
        return PicklistFieldValuesListofMap;   
    }
}