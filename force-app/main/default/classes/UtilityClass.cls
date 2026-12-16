public with sharing class UtilityClass 
{
    @AuraEnabled(cacheable=true)
    public static Map<String, Integer> MapDemo()
    {
        Map<string, Integer> testMap = new Map<String, Integer>();
        testMap.put('Ardhendu Singh', 1);
        testMap.put('John f Abraham', 2);
        testMap.put('Atif Aslam', 3);
        testMap.put('Jannat zubair', 4);

        return testMap;
    }

    @AuraEnabled(cacheable=true)
    public static string testName(){
        return 'Test string';
    }
    
}