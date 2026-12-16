public with sharing class SearchExternalAccounts_Ctrl {
    
    @AuraEnabled(cacheable=true)
    public static List<UtilBase.FieldSetField> getFieldSetFieldsByFieldSetName(String objectApiName, String fieldSetName){
        try {
           return UtilBase.getFieldSetFieldsByFieldSetName(objectApiName, fieldSetName);
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }  
    }
}