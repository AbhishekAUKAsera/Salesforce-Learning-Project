public with sharing class DisplaySobjectsPicklistsFields 
{
    private final static Map<String, List<Schema.PicklistEntry>> apexCache = new Map<String, List<Schema.PicklistEntry>>();
    @AuraEnabled(cacheable=true)
    Public static List<Map<String, String>> DisplayObjectsNames()
    {
        List<Map<String, String>> ObjectNames = new List<Map<String, String>>();
        Map<String, Schema.SobjectType> AllSobjectNameToken = Schema.getGlobalDescribe();
        For(Schema.SobjectType sobjtype : AllSobjectNameToken.values())
        {
            Map<String, String> objinfo = new Map<String, String>();
            Schema.DescribeSObjectResult sresult = sobjtype.getDescribe();
            String Objectlabel = sresult.getLabel();
            String ObjectName = sresult.getName();
            objinfo.put('label', Objectlabel);
            objinfo.put('value', ObjectName);

            ObjectNames.add(objinfo);
        }
        return ObjectNames;
    }
    @AuraEnabled(cacheable=true)
    Public static Map<String, List<Map<String, String>>> DisplayPickListFields(String SobjectName)
    {
        Map<String, List<Map<String, String>>> FieldInfoMaps = new Map<String, List<Map<String, String>>>();
        
        	List<Map<String, String>> sobjectPickListFields = new List<Map<String, String>>();
        	List<Map<String, String>> ReferenceListofMaps = new List<Map<String, String>>();
        	List<Map<String, String>> NonReferenceListofMaps = new List<Map<String, String>>();
        
        SObjectType objectData = Schema.getGlobalDescribe().get(SobjectName);
        Map<String, Schema.SobjectField> mfields = objectData.getDescribe().fields.getMap();

        for(String s : mfields.keyset())
        {
            Map<String, String> objinfo1 = new Map<String, String>();
            Schema.describefieldresult sch = mfields.get(s).getdescribe();
            DisplayType fieldType = sch.getType();            
            if(fieldType == Schema.DisplayType.Picklist)
            {
                objinfo1.put('label', sch.getLabel());
                objinfo1.put('value', sch.getName());
                sobjectPickListFields.add(objinfo1);
            } 
            if(fieldType == Schema.DisplayType.Reference)   
            {
                Map<String, String> ReferenceFieldMap = new Map<String, String>();
                ReferenceFieldMap.put('label', sch.getLabel());
                ReferenceFieldMap.put('value', sch.getName());
                ReferenceListofMaps.add(ReferenceFieldMap);
            }
            else   
            {
                Map<String, String> NonReferenceFieldMap = new Map<String, String>();
                NonReferenceFieldMap.put('label', sch.getLabel());
                NonReferenceFieldMap.put('value', sch.getName());
                NonReferenceListofMaps.add(NonReferenceFieldMap);
            }       
        }
        FieldInfoMaps.put('Picklist', sobjectPickListFields);
        FieldInfoMaps.put('Reference', ReferenceListofMaps);
        FieldInfoMaps.put('NonReference', NonReferenceListofMaps);
        return FieldInfoMaps;           
    }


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

    @AuraEnabled
    Public static void CreateATValidationsRecord(String ObjectName, List<String> FieldsSelected, String PicklistFieldName, String picklistfieldvalue)
    {
        List<AT_Validations__c> valid = [Select id, Object_Name__c, RequiredFields__c, PickList_Field_Name__c, Picklist_Field_Value__c from AT_Validations__c where Object_Name__c =: ObjectName];
       // String [] RequiredFields = new String[]{};
        //String [] RequiredFieldsUpdatedOne = new String[]{};
            if(valid.isEmpty())
            {
                AT_Validations__c valid1 = new AT_Validations__c();
                valid1.Name = 'ATVALIDATION__' + ObjectName;
                valid1.Object_Name__c = ObjectName;
                valid1.RequiredFields__c = String.join(FieldsSelected, ',');
                valid1.PickList_Field_Name__c = PicklistFieldName;
                valid1.Picklist_Field_Value__c = picklistfieldvalue;
              
                insert valid1;
            }
            else 
            {
                valid[0].Name = 'ATVALIDATION__' + valid[0].Object_Name__c;
                valid[0].RequiredFields__c = String.join(FieldsSelected, ',');
                valid[0].PickList_Field_Name__c = PicklistFieldName;
                valid[0].Picklist_Field_Value__c = picklistfieldvalue;

                update valid;
            }      
    }
}