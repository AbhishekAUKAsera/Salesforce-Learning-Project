@RestResource(urlMapping='/api/Account/*')
global with sharing class MyFirstRestAPIClass {

    @HttpGet
    global static Account doGet(){
        RestRequest req = RestContext.request;
        RestResponse res = RestContext.response;
        String AccNumber = req.requestURI.substring(req.requestURI.lastIndexOf('/')+1);
        Account result = [SELECT Id, Name, Phone, Website FROM Account WHERE AccountNumber = :AccNumber ];
        System.debug('RESULT ' + result);
        return result;
    }
    @HttpDelete
    global static void doDelete(){
        RestRequest req = Restcontext.request;
        RestResponse res = RestContext.response;
        String AccNumber = req.requestURI.substring(req.requestURI.lastIndexOf('/')+1);
        Account result = [Select id, Name, phone, website from Account where AccountNumber =: AccNumber];
        Delete result;
    }
    @HttpPost
    global static string doPost(string name, String phone, String AccountNumber){
        Account acc = new Account();
        acc.Name = name;
        acc.phone = phone;
        acc.AccountNumber = AccountNumber;
        
        insert acc;
        
        return acc.Id;
    }
    
}