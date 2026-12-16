public with sharing class JSONController {
    
    @AuraEnabled(cacheable=true)
    public static string getJSONString(){
        String JsonString = '[{"name" : "John Doe", "email" : "john.doe@example.com"}, {"name" : "Jane Smith", "email" : "jane.smith@example.com"}]';
        Return JsonString;
    }
}