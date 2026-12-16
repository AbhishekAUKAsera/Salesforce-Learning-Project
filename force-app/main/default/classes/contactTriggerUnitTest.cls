@isTest
public class contactTriggerUnitTest {
	
    @testsetup
    Public static void setupdata(){
        Account acc = TestUtility.prepareAccount('Account');
        /*Account acc = new Account(Name = 'Account', Description='Account with setup method');
        insert acc;*/
        
         Account acc1 = TestUtility.prepareAccount('Account New');
        // insert acc1;
        
        List<Contact> conList = TestUtility.prepareContact(acc.Id, 'Abi', 'LAstName', 2);
        
       /* Contact con = new Contact(FirstName='Amit', LastName='Singh', AccountId=acc.Id, Email='abhishek.kasera@ksolves.com');
        
        Contact con1 = new Contact(FirstName='SFDC', LastName='Panther', AccountId=acc.Id, Email='abhishek.kasera@ksolves.com');*/
        insert conList;
    }
   /* 
    public static testmethod void beforeInsert(){
    }
    public static testmethod void AfterInsert(){
    }*/
    public static testmethod void beforeUpdate(){
        Account acc = [Select id, Name from Account where name = 'Account New'];
        Contact con = [Select id, Name, AccountId from Contact Limit 1];
        con.AccountId = acc.Id;
        con.Email = 'updateEmail@gmail.com';
        Test.startTest();
        update con;
        Account accupdated = [Select id, name, Number_of_contacts__c from Account where name = 'Account New'];
        System.assertEquals(1, accupdated.Number_of_Contacts__c);
        Test.stopTest();
    }
    public static testmethod void beforeDelete(){
        Contact con = [Select id, Name, AccountId from Contact Limit 1];
        Test.startTest();
         	delete con;
        	Account accupdated = [Select id, name, Number_of_contacts__c from Account where name = 'Account'];
        	//System.assertEquals(0, accupdated.Number_of_Contacts__c);
        Test.stopTest();
    }
    public static testmethod void afterUndelete(){
        Contact con = [Select id, Name, AccountId from Contact Limit 1];
        delete con;
        Test.startTest();
        try{
           undelete con; 
        }
        catch(System.Exception ex){   
        }
        Test.stopTest();
    }
}