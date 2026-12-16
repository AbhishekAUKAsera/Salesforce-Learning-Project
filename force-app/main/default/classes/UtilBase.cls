public with sharing class UtilBase {

    private static Map<String, List<FieldSetField>> CacheFieldSetFields = new Map<String, List<FieldSetfield>>();
    private static Map<String, Schema.describeSobjectResult> objectDescribeMap = new Map<String, Schema.describeSobjectResult>();

    public class FieldSetField{
        @AuraEnabled
        public Boolean Required;
        @AuraEnabled
        public String fieldApiName;
        @AuraEnabled
        public String fieldLabel;
        @AuraEnabled
        public String displayType;

        public FieldSetField(Schema.FieldSetMember fieldSetMember){
            this.required = fieldSetMember.getRequired();
            this.fieldApiName = fieldSetMember.getFieldPath();
            this.fieldLabel = fieldSetMember.getLabel();
            this.displayType = fieldSetMember.getType().name();
        }

        @SuppressWarnings('PMD.EmptyStatementBlock')
        public FieldSetField(){

        }
    }

    public static List<FieldSetField> getFieldSetFieldsByFieldSetName(String objectApiName, String fieldSetName){
        String CacheKey = objectApiName + '.' + fieldSetName;
        if(CacheFieldSetFields.containsKey(CacheKey)){
            return CacheFieldSetFields.get(CacheKey);
        }
        List<Schema.FieldSetMember> fieldSetMembers = ((Sobject)Type.forName(objectApiName).newInstance()).getSobjectType().getDescribe().fieldSets.getMap().get(fieldSetName).getFields();
        List<fieldSetField> fields = new List<fieldSetField>();
        for(schema.FieldSetMember fieldSetMember : fieldSetMembers){
            FieldSetField fieldsetfield = new FieldSetField(fieldSetMember);
            fields.add(FieldSetField);
        }
        CacheFieldSetFields.put(CacheKey, fields);
        return fields;
    }
    Public static List<schema.PicklistEntry> getPickListEntries(String objectName, String fieldName){
        Schema.sobjectType token = getSobjectTypeName(objectName);
        return getPickListEntries(token, fieldName);
    }
    public static SobjectType getSobjectTypeName(String objectTypeName){
        DescribeSobjectResult result = getObjectResult(objectTypeName);
        return result == null ? null : result.getSObjectType();
    }
    public static schema.DescribeSobjectResult getObjectResult(String objectName){
        if(objectDescribeMap.containsKey(objectName)){
            return objectDescribeMap.get(objectName);
        }else{
            try{
                List<Schema.DescribeSobjectResult> describeSobjectResults = Schema.describeSobjects(new List<String>{objectName}, SobjectDescribeOptions.DEFERRED);
                Schema.DescribeSobjectResult describeSobjectResult;
                if(!describeSobjectResults.isEmpty()){
                    describeSobjectResult = describeSobjectResults[0];
                }
                objectDescribeMap.put(objectName, describeSobjectResult);

                return describeSobjectResult;
            }catch(InvalidParameterValueException e){
                return null;
            }
        }
    }
    public static List<Schema.PicklistEntry> getPicklistEntries(Schema.SobjectType token, String fieldName){
        Schema.DescribeSobjectResult describe = token.getDescribe();
        Map<String, Schema.SobjectField> fieldMap = describe.fields.getMap();
        return fieldMap.get(fieldName).getDescribe().getPicklistValues();
    }
    public static String getRecordTypeName(String objectApiName, String recordTypeId){
        try{
            List<Schema.DescribeSObjectResult> SobjectDescribeResults = Schema.describeSobjects(new List<String>{objectApiName}, SObjectDescribeOptions.DEFERRED);
            if(!SobjectDescribeResults.isEmpty()){
                Schema.DescribeSObjectResult describeResult = SobjectDescribeResults[0];
                for(schema.RecordTypeInfo rtInfo : describeResult.getRecordTypeInfos()){
                    if(rtInfo.getRecordTypeId() == recordTypeId){
                        return rtInfo.getName();
                    }
                }
            }
        }
        catch(Exception ex){
            return null;
        } 
        return null;   
    }
    public Static List<String> getFields(String SelectedObject){
        Schema.SobjectType sobjType = ((Sobject)Type.forName(SelectedObject).newInstance()).getSobjectType();
        Schema.DescribeSobjectResult r = sobjType.getDescribe();
        Map<string, Schema.SobjectField> mapofField = r.fields.getMap();
        List<string> reqFields = new List<String>(mapofField.KeySet());
        return reqFields;
    }
    /*
        The getSObjectType() method in Salesforce Apex is used to retrieve the Schema.SObjectType object for a 
        given Id or sObject instance. This method is particularly useful when working with dynamic Apex, 
        where the specific object type might not be known at compile time.
    */

    @InvocableMethod(label='Get Object Name' description='Returns the Object Name based on the record Id' Category='Sobjects')
    public static List<String> returnObjectName(List<string> recordIdStrings){
        List<String> objectNames = new List<String>();
        String recordIdString = recordIdStrings[0];
        if(String.isNotEmpty(recordIdString)){
            Id recordId = Id.valueOf(recordIdStrings[0]);
            String ObjectName = recordId.getSobjectType().getDescribe().getName();
            objectNames.add(objectName);
        }
        return objectNames;
    }
    public static Sobject[] filter(Sobject[] coll, Schema.SobjectField field, Object value){
        return filter(coll, field, value, true);
    }
    public static List<Sobject> filter(List<Sobject> coll, Schema.SobjectField field, Object value, Boolean IncludeOrExclude){
        if(shouldCallSetFilter(value)){
            return filter(coll, field, (Set<String>)value, includeOrExclude);
        }
        List<Sobject> res = new List<Sobject>();
        if(coll == null || field == null) {
            return res;
        }
        for(sobject x : coll){
            Object fieldValue = getFieldValue(x, field);
            if(shouldIncludeItem(value, fieldValue, includeorExclude)){
                res.add(x);
            }
        }
        return res;
    }
    private static boolean shouldIncludeItem(object value, object fieldValue, Boolean includeorExclude){
        return (value == fieldValue && includeOrExclude) || (!includeorExclude && value != fieldValue);
    }
    public static boolean shouldCallSetFilter(object value){
        return value != null && (value instanceof Set<String> || value instanceof Set<Id>); 
    }
    public static List<Sobject> filter(List<Sobject> coll, schema.SobjectField field, Set<String> value){
        return filter(coll, field, value, true);
    }
//for schema.SobjectField parameter you can pass the value like Account.Name
    public static List<Sobject> filter(List<Sobject> coll, schema.SobjectField field, Set<String> value, Boolean IncludeorExclude){
        return filter(coll, field, value, true);
    }
    /*public static List<sobject> filter(List<Sobject> coll, Schema.SobjectField field, Set<string> value, Boolean IncludeorExclude){
        List<Sobject> res = new List<Sobject>();
        if(coll == null || field == null){
            return res;
        }
        for(Sobject x : coll){
            object val = getFieldValue(x, field);
            if((IncludeorExclude && value.contains((String)val)) || (!IncludeorExclude && !value.contains((String)val))){
                res.add(x);
            }
        }
        return res;
    }*/
//for schema.SobjectField parameter you can pass the value like Schema.Account.AccountNumber
//for schema.SobjectType parameter you can pass the value like Account.SobjectType, Contact.SobjectType
    private static Object getFieldValue(Sobject obj, Schema.SobjectField field){
        if(field == null || obj == null){
            return null;
        }
        try{
            return obj.get(field);
        }catch(Exception err){
            return null;
        }
    }
    public static string getFormattedDateTimeString(Datetime d){
        if(!Test.isRunningTest()){
            return d == null ? null : d.formatGmt('yyyy-MM-dd\'T\'HH:mm:ss.SSS\'Z\'');
        }else{
            return d == null ? null : d.format();
        }
    }
    public static String formatNull(String value){
        return value == null ? '' : value;
    }
//for schema.SobjectField parameter you can pass the value like Schema.Account.AccountNumber
//for schema.SobjectType parameter you can pass the value like Account.SobjectType, Contact.SobjectType
    public static void setDefaultIfBlank(SObject quote, Schema.SobjectField field, String value){
        if(String.isBlank((String)quote.get(field))){
            quote.put(field, value);
        }
    }
    
}