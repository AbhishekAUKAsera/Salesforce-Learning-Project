public with sharing class DataTableDemoController {
    
    Public class DataTableWrapper{
        @AuraEnabled
        Public String empName;
        @AuraEnabled
        Public String empEmail;
        @AuraEnabled
        Public String empPhone;
        @AuraEnabled
        public string empWebsite;
        @AuraEnabled
        public String empId;       
    }

    @AuraEnabled(cacheable=false)
    Public static List<DataTableWrapper> imperativeCall(Integer recToReturn)
    {
        return getRandomEmployees(recToReturn);
    }

    @AuraEnabled(cacheable=false)
    Public static List<DataTableWrapper> wireCall(Integer recToReturn)
    {
        return getRandomEmployees(recToReturn);
    }


    Private static List<DataTableWrapper> getRandomEmployees(Integer recToReturn)
    {
        List<DataTableWrapper> lstRet = new List<DataTableWrapper>();
        for(integer i = 0;  i < recToReturn; i++)
        {
            DataTableWrapper obj = new DataTableWrapper();
            obj.empId = DummyData_Generator.generateRandomString(18);
            obj.empName = DummyData_Generator.generateRandomString(15);
            obj.empEmail = DummyData_Generator.getRandomEmail();
            obj.empPhone = String.valueOf(DummyData_Generator.generateRandomNumber(10));
            obj.empWebsite = DummyData_Generator.generateRandomString(15) + '.com';
            
            lstRet.add(obj);
            System.debug('lstRet ' + lstRet);
        }
        return lstRet;
    }

}