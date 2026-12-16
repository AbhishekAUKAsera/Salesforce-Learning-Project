public with sharing class kapilSirController {
    @AuraEnabled(cacheable=true)
    public static List<Map<String, String>> DisplayObjects(){
        List<Map<String, String>> ObjectNames = new List<Map<String, String>>();
        Map<String, Schema.SObjectType> AllSobjectNameToken = Schema.getGlobalDescribe();
        for(Schema.SObjectType thisObj : AllSobjectNameToken.values()) {
            Map<String, String> objInfo = new Map<String, String>();
            Schema.DescribeSObjectResult sresult = thisObj.getDescribe();
            String Objectlabel = sresult.getLabel();
            String ObjectName = sresult.getName();
            objinfo.put('label', Objectlabel);
            objinfo.put('value', ObjectName); 
            
            ObjectNames.add(objinfo);  
        }
        return ObjectNames;
    }
    //fieldname , fieldlabel, isSelected
    @AuraEnabled(cacheable=true)
    public static List<fieldWrapper> DisplayFields(String selectedObject){
        List<String> fieldNames = new List<String>();
        List<fieldWrapper> lstWrap = new List<fieldWrapper>();
        String fieldLabel='';
        String fieldAPIName='';

        Map<String, Schema.sobjectType> gd = Schema.getGlobalDescribe();
        Schema.sobjectType sobjType = gd.get(selectedObject);
        Schema.DescribeSObjectResult d = sobjType.getDescribe();
        Map<String, Schema.SObjectField> MapofField = d.fields.getMap();
        System.debug(MapofField);
        for(String fieldName : MapofField.keySet()) {

            Map<String, String> fieldInfo = new Map<String, String>();
            Schema.SObjectField field = MapofField.get(fieldName);
            Schema.DescribeFieldResult F = field.getDescribe();

            fieldLabel = F.getLabel();
            fieldAPIName = F.getName();

            fieldWrapper fw = new fieldWrapper(FieldAPIName, FieldLabel, false);
            lstWrap.add(fw);

            fieldInfo.put('label', fieldLabel);
            fieldInfo.put('value', fieldAPIName); 

            fieldNames.add(FieldAPIName);  
        }
        return lstWrap;
    }

    @AuraEnabled(cacheable=false)
    public static void createGlobalSettingRecord(String SelectedObject, List<String> SelectedFields){
        Global_Setting__c Gs = new Global_Setting__c();
            gs.Fields_Selected__c = String.Join(SelectedFields, ',');
            gs.Object_Selected__c = SelectedObject;

        insert gs;
    }

    public class fieldWrapper{
        @AuraEnabled
        public string fieldName{get;set;}
        @AuraEnabled
        public string fieldLabel{get;set;}
        @AuraEnabled
        public Boolean isSelected{get;set;}

        public fieldWrapper(String fieldName, String fieldLabel, Boolean isSelected){
            this.fieldName = fieldName;
            this.fieldLabel = fieldLabel;
            this.isSelected = isSelected;
        }
    }

}