@isTest
public class AccountTriggerHandlerTest {
    
    @Testsetup
    private static void setup(){
        List<Account> accList = new List<Account>();
        for(integer i=0; i<2; i++){
            Account acc = new Account();
            acc.Name = 'Test';
            acc.BillingCity = 'TestCity';
            acc.BillingCountry = 'TestCountry';
            acc.BillingState = 'TestState';
            acc.BillingStreet = 'TestStreet';
            acc.BillingPostalCode = '123456';
            if(i == 0){
             	 acc.Copying_Billing_to_Shipping__c = true;   
            }
            accList.add(acc);
        }
        //In 1 method you can use only 1 test.starttest or stop test for governer limit reset..
        Test.startTest();
        insert accList;
        Test.stopTest();
    }
    
    @isTest
    private static void copyBillingToShippingInsertTest(){
        List<Account> accList = new List<Account>();
        for(integer i=0; i<2; i++){
            Account acc = new Account();
            acc.Name = 'Test';
            acc.BillingCity = 'TestCity';
            acc.BillingCountry = 'TestCountry';
            acc.BillingState = 'TestState';
            acc.BillingStreet = 'TestStreet';
            acc.BillingPostalCode = '123456';
            acc.Copying_Billing_to_Shipping__c = true;
            
            accList.add(acc);
        }
        //In 1 method you can use only 1 test.starttest or stop test for governer limit reset..
        Test.startTest();
        insert accList;
        Test.stopTest();
        
        Account updatedAcc = [SELECT Id, ShippingCity FROM Account WHERE Id =: accList[0].Id];
        System.assertEquals(accList[0].Billingcity, updatedAcc.ShippingCity);
    }
   /* 
    @isTest
    private static void copyBillingToShippingUpdateTest(){
        List<Account> accList = new List<Account>();
        for(integer i=0; i<2; i++){
            Account acc = new Account();
            acc.Name = 'Test';
            acc.BillingCity = 'TestCity';
            acc.BillingCountry = 'TestCountry';
            acc.BillingState = 'TestState';
            acc.BillingStreet = 'TestStreet';
            acc.BillingPostalCode = '123456';
            
            accList.add(acc);
        }
        //In 1 method you can use only 1 test.starttest or stop test for governer limit reset..
        Test.startTest();
        insert accList;
        for(integer i=0; i<2; i++){
            accList[i].Copying_Billing_to_Shipping__c = true;
        }
        update accList;
        Test.stopTest();
        
        Account updatedAcc = [SELECT Id, ShippingCity FROM Account WHERE Id =: accList[0].Id];
        System.assertEquals(accList[0].Billingcity, updatedAcc.ShippingCity);
    }*/
    
    @isTest
    private static void copyBillingToShippingUpdateTest1(){
        Account acc = [SELECT Id, Copying_Billing_to_Shipping__c, Billingcity FROM Account WHERE Name = 'Test1' LIMIT 1];
        Test.startTest();
        acc.Copying_Billing_to_Shipping__c = true;
        update acc;
        Test.stopTest();
        
        Account updatedAcc = [SELECT Id, ShippingCity FROM Account WHERE Id =: acc.Id];
        System.assertEquals(acc.Billingcity, updatedAcc.ShippingCity);
    }
    
    @isTest
    private static void copyBillingToShippingUsingTestUtility(){
        List<Account> accList = TestUtility.createAccountRecords('Test', 4, false);
        for(Integer i=0; i<4; i++){
            accList[i].BillingCity = 'TestCity';
            accList[i].BillingCountry = 'TestCountry';
            accList[i].BillingState = 'TestState';
            accList[i].BillingStreet = 'TestStreet';
            accList[i].BillingPostalCode = '123456';
            accList[i].Copying_Billing_to_Shipping__c = true;
        }
        Test.startTest();
        insert accList;
        Test.stopTest();
        
        Account updatedAcc = [SELECT Id, ShippingCity FROM Account WHERE Id =: accList[1].Id];
        System.assertEquals(accList[1].Billingcity, updatedAcc.ShippingCity);
    }
}