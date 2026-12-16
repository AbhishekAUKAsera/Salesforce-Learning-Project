public class Mapvalue 
{
    @AuraEnabled
    public static map<string, String> getmyMap()
    {
        map<String, String> putkeyvalue = new map<string,string>();
        putkeyvalue.put('key1', 'Value1');  // Setting key,value in map
        putkeyvalue.put('key2', 'Value2');
        putkeyvalue.put('key3', 'Value3');
        return putkeyvalue;
    }
    
}