@isTest
public class TestDataFactory {
	
    public static void insertAccount(){
        //creating test record
        List<Account> acc = new List<Account>{new Account(Name='Salesforce', Phone='1234'), new Account(Name='Noob', Phone='1235')};
          
            List<Account> accList = new List<Account>{new Account(Name='IRON MAN', Phone='+1 789546088'), 
            new Account(Name='HULK', Phone='8026482219')};
             
                //test.startTest, stoptest we use so that governor Limit get reset
                Test.startTest();
                	insert accList;
        		Test.stopTest();
    }
}