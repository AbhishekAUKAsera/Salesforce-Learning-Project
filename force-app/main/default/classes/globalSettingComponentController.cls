public with sharing class globalSettingComponentController {
    @AuraEnabled(cacheable=false)
    public static List<GlobalSetting> getAllGlobalSetting(ID globalId){
        List<GlobalSetting> wrapperOppList=new List<GlobalSetting>();
       for(Global_Setting__c gs : [Select id, checkbox_1__c, checkbox_2__c from Global_Setting__c where
       id=:globalId ]){
        GlobalSetting gw = new GlobalSetting();
            gw.checkbox1 = gs.checkbox_1__c;
            gw.checkbox2 = gs.checkbox_2__c;
            gw.recordId =  gs.id;

            wrapperOppList.add(gw);
       }
       saveRecord(wrapperOppList[0]);
       return wrapperOppList;
    } 

    @AuraEnabled(cacheable=false)
    public static List<Global_Setting__c> saveRecord(GlobalSetting gw){
        //First allot the wrapper values to Globalsetting object again
        List<Global_Setting__c> WrapperGlobalList = new List<Global_Setting__c>();

            Global_Setting__c gs = new Global_Setting__c();
                gs.checkbox_1__c = gw.checkbox1;
                gs.checkbox_2__c = gw.checkbox2;

            WrapperGlobalList.add(gs);
        //Performing the Upsert Operation.
            upsert WrapperGlobalList;

        return WrapperGlobalList;
    }

    Public class GlobalSetting{
        @AuraEnabled
        Public Boolean checkbox1{get;set;}
        @AuraEnabled
        Public boolean checkbox2{get;set;}
        @AuraEnabled
        public Id recordId{get;set;}
    }
    
}