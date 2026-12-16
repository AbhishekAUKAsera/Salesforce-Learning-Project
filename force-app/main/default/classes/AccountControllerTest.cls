@isTest
public class AccountControllerTest {
    //Test setup method to create testrecords once and access them in every test class
    //the testing framework executes the testsetup method first before any test method in test class.
    //Records created in testsetup methods are available to all test methods in test classes and are rolled back at the end of test
    //classes.
    /*
    @testsetup static void testData(){
        //Our Test class can't access Salesforce Org data so we have to use (seeAllData=true) at class level..
        List<Account> acc = new List<Account>{new Account(Name='IRON MAN', Phone='+1 789546088'), 
            new Account(Name='HULK', Phone='8026482219')};
                
                insert acc;
    }*/
    @isTest static void testAccountList(){
        
        TestDataFactory.insertAccount();
        //after creating the test data this below method will get the above data.
        List<Account> accList = AccountController.getAccountList(); //for this we have to use (seeAllData=true)
        System.assertEquals(2, accList.size());
    }
    
    @isTest static void testAccountByName(){
       /* List<Account> acc = new List<Account>{new Account(Name='IRON MAN', Phone='+1 789546088'), 
            new Account(Name='HULK', Phone='8026482219')};
                
                insert acc;*/
         TestDataFactory.insertAccount();
        Account accrecord = AccountController.getAccountByName('IRON MAN');
        System.assert(accRecord != null);
    }
    
}