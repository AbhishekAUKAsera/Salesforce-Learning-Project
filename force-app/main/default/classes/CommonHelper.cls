public class CommonHelper {

    public static void DoDmlOperations(){
        User userToDeactivate = [SELECT Id, username, IsActive FROM User WHERE username = 'kapilkaushik@ksolves.com' LIMIT 1];
        if(userToDeactivate.id != null){
            userToDeactivate.IsActive = False;
            update userToDeactivate;
            
           // createHrRecord();
           Account acc = new Account();
            acc.Name = 'Future Account';
            acc.Rating = 'Hot';
            acc.Industry = 'Finance';
            acc.AnnualRevenue = 64578893;
            acc.Active__c = 'Yes';
            acc.Phone = '9647390003';
            acc.Fax = '6739300030';
            acc.Ownership = 'Private';
            
            //Convert the Account Record into String by using System.JSON.serialize()
            String accRecord = System.JSON.serialize(acc);
            createHrRecord(accRecord);
        }
    }
    //in order to make callout to third party use @future(callout=true)
    /*@future()
    public static void createHrRecord(List<Id> accountRecordId){
        
        List<Account> lstAccount = [SELECT Id, Name, Rating FROM Account WHERE ID IN : accountRecordId];
        
        Hiring_Manager__C hrRecord = new Hiring_Manager__C();
        hrRecord.Name = 'Himanshu Arora';
        hrRecord.Email_Id__c = 'himashuarora3@gmail.com';
        hrRecord.Location__c = 'Mumbai';
        hrRecord.Contact_Number__c = '09035674731';
        
        insert hrRecord;
    }*/
    @future()
    public static void createHrRecord(String acc){
        
        Account accRecord = (Account)System.JSON.deserialize(acc, Account.class);
        //List<Account> lstAccount = [SELECT Id, Name, Rating FROM Account WHERE ID IN : accountRecordId];
        
        Hiring_Manager__C hrRecord = new Hiring_Manager__C();
        hrRecord.Name = 'Himanshu Arora';
        hrRecord.Email_Id__c = 'himashuarora3@gmail.com';
        hrRecord.Location__c = 'Mumbai';
        hrRecord.Contact_Number__c = '09035674731';
        
        insert hrRecord;
    }
}