global with sharing class PicklistUtils 
{
    // Cache for dynamic Apex calls
    private final static Map<String, List<Schema.PicklistEntry>> apexCache = new Map<String, List<Schema.PicklistEntry>>();
    
    Public static List<Schema.PicklistEntry> getPicklistValues(SobjectType sobjecttype, Schema.SObjectField Field)
    {
        String CacheKey = String.valueOf(sobjecttype) + '.' + String.valueOf(Field);
        List<Schema.PicklistEntry> entries = apexCache.get(cacheKey);
        if(entries == null)
        {
            entries = Field.getDescribe().getPicklistValues();
        }
        System.debug(entries);
        return entries;
    }
    global static List<Schema.PicklistEntry> getPicklistValues(String objectName, String fieldName)
    {
        String cachekey = objectName +  '.' + fieldName;
        List<Schema.PicklistEntry> entries = apexCache.get(cachekey);
        if(entries == null)
        {
            Schema.DescribeSObjectResult objDescription  = Schema.describeSObjects(new List<String> {objectName})[0];
            // Retrieve field map and check that field exists
            Schema.SObjectField field = objDescription.fields.getMap().get(fieldName);
            System.debug('Schema.SObjectField..: ' + field);
            if (field == null) 
            {
                InvalidParameterValueException e = new InvalidParameterValueException('fieldName',fieldName);
                e.setMessage('Could not find field ' + fieldName + ' on object ' + objectName);
                throw e;
            }
            // Get picklist values
            entries = field.getDescribe().getPickListValues();
            // Exclude inactive picklist values
            entries = getActivePicklistEntries(entries);
            // Cache entries
            apexCache.put(cacheKey, entries);
        }
         System.debug('entries..: ' + entries);
        return entries;
    }
    
    private static List<Schema.PicklistEntry> getActivePicklistEntries(
        List<Schema.PicklistEntry> entries
    ) {
        List<Schema.PicklistEntry> activeEntries = new List<Schema.PicklistEntry>();
        for (Schema.PicklistEntry entry : entries) {
            if (entry.isActive()) {
                activeEntries.add(entry);
            }
        }
        return activeEntries;
    }
    

}