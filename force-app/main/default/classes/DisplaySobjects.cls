public with sharing class DisplaySobjects {
    
    @AuraEnabled(cacheable=true)
    Public static List<Map<String, String>> DisplayObjectsNames()
    {
        List<Map<String, String>> ObjectNames = new List<Map<String, String>>();

        Map<String, Schema.SObjectType> gd = Schema.getGlobalDescribe();
        for(Schema.SObjectType sobj : gd.values())
        {
            Map<String, String> objinfo = new Map<String, String>();
            Schema.DescribeSObjectResult sresult = sobj.getDescribe();
            String label = sresult.getLabel();
            string name = sresult.getName();
            objinfo.put('label', label);
            objinfo.put('value', name);

            ObjectNames.add(objinfo);
        }

        return ObjectNames;
    }

    @AuraEnabled(cacheable=true)
    Public static List<Map<String, String>> getSobjectFields(String SobjectName)
    {
        SObjectType objectData = Schema.getGlobalDescribe().get(SobjectName);
        Map<String, Schema.SobjectField> mfields = objectData.getDescribe().fields.getMap();

        List<Map<String, String>> sObjectDetailsList = new List<Map<String, String>>();

        for(String s : mfields.keyset())
        {
            Map<String, String> objinfo1 = new Map<String, String>();
            Schema.describefieldresult sch = mfields.get(s).getdescribe();
            String label = sch.getLabel();
            string name = sch.getName();
            objinfo1.put('label', label);
            objinfo1.put('value', name);
            sObjectDetailsList.add(objinfo1);
        }
        return sObjectDetailsList;
    }

    @AuraEnabled(cacheable=true)
    Public static String PrepareQuery(List<String> SelectedFieldLabel, String SelectedObjectName)
    {
        String s = String.join(SelectedFieldLabel, ',');
        return 'Select ' + s + ' from ' + SelectedObjectName;
    }

    @AuraEnabled(cacheable=true)
    Public static List<Sobject> fetchRecordsFromQuery(String query)
    {
        List<Sobject> querydata = Database.query(query);
        return querydata;
    }
}