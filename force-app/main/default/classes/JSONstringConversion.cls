public with sharing class JSONstringConversion {
  public static void ConvertJsonToMap() {
    String JsonString = '{"name" : "Eva James", "age" : 30, "isActive" : true}';

    Map<string, Object> resultMap = (Map<String, Object>) JSON.deserializeUntyped(
      JsonString
    );
    System.debug('RESULT MAP ' + resultMap);

    String name = String.valueOf(resultMap.get('name'));
    Integer age = (Integer) resultMap.get('age');
    Boolean isActive = (Boolean)resultMap.get('isActive');

        System.debug('Name: ' + name);
        System.debug('Age: ' + age);
        System.debug('Is Active: ' + isActive);
  }
}