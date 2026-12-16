public class contactPromiseController {

    @AuraEnabled
    public static Contact getContactDetails(Id recordId){
        return [select Id, FirstName, LastName, Phone, Email From Contact where id =: recordId];
    }

    @AuraEnabled
    Public static String getTextMethod1()
    {
        return 'APEX-METHOD-1';
    }

    @AuraEnabled
    Public Static String getTextMethod2()
    {
        return 'APEX-METHOD-2';
    }

    @AuraEnabled
    public static string getTextMethod3(){
        return 'APEX-METHOD-3';
    }
}