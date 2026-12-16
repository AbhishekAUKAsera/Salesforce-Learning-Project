public with sharing class DynamicColumnTableHandler {
  @AuraEnabled(cacheable=true)
  public static Map<String, String> getAllColumnsDetail(String ObjectApiName) {
    Map<String, String> fieldToLabelMap = new Map<String, String>();
    Schema.SobjectType loadSchema = Schema.getGlobalDescribe()
      .get(objectApiName);
    Map<String, Schema.SObjectField> fieldMap = loadSchema.getDescribe()
      .fields.getMap();
    for (Schema.SObjectField fld : fieldMap.values()) {
      if (fld.getDescribe().isAccessible()) {
        fieldToLabelMap.put(
          fld.getDescribe().getName(),
          String.valueOf(fld.getDescribe().getLabel())
        );
      }
    }
    //fieldToLabelMap {AccountNumber=Account Number, AccountSource=Account Source}
    return fieldToLabelMap;
  }

  @AuraEnabled
  public static Map<String, List<String>> showAddData(
    Object selectedFieldAndObject
  ) {
    Map<String, List<String>> MapAllData = new Map<String, List<String>>();
    Map<String, Object> values = (Map<String, Object>)selectedFieldAndObject;
    List<String> AllColumns = (List<String>) values.get('columnNames');
    String ObjectName = (String) values.get('objectName');

    MapAllData.put(ObjectName, AllColumns);

    return MapAllData;

    /* List<String> fieldList = (List<String>) JSON.deserialize(selectedField, List<String>.class);
        String query = 'Select Id';
        for(String str : fieldList)
        {
            query += ', ' + str; 
        }
        query += ' from ' + ObjectName;
        System.debug('Test..: ' + query);
        List<Sobject> sobjectData = Database.query(query);
        return sobjectData;*/
  }
}