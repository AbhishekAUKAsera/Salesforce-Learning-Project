public class AttributeTypes 
{
    @AuraEnabled
    Public static String[] getStringArray()
    {
        String [] arrayItems = new String[]{'violet', 'Indigo', 'Blue', 'Pink'};
        return arrayItems;
    }

}