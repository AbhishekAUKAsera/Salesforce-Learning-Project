@isTest
public class Q_classDemoUnitTest {
    
    static testMethod void QdemoTest(){
        
        Account acc = new Account();
        acc.Name ='Andhiyo se ladega sholo se jalega darling traffic bahut hai agar kal aau to chalega';
        insert acc;
        
        Q_classDemo qtc = new Q_classDemo(acc);
        
        Test.startTest();
			Id QueuejobbatchId = System.enqueueJob(qtc);       
        Test.stopTest();
        
        AsyncApexJob queuejobInfoTest = [SELECT Id, JobType, Status, JobItemsProcessed, TotalJobItems, NumberOfErrors, ApexClassId, MethodName FROM AsyncApexJob
                   where id =: QueuejobbatchId]; 
        /*
        List<Contact> conList = [Select id, AccountId, FirstName, LastName from Contact where AccountId=:acc.Id]; 
        System.assertNotEquals(null, conList);
        System.assertEquals(1, conList.size(), 'There are more than 1 contact found');
        System.assertEquals('Queueable', conList.get(0).firstName); */
        
        List<Account> lstAccount = [Select id, Name, Industry from Account where id =: acc.Id];
         System.assertNotEquals(null, lstAccount);
        System.assertEquals(1, lstAccount.size());
        System.assertEquals('Account Update by Imran', lstAccount.get(0).Name);
         System.assertEquals('Agriculture', lstAccount.get(0).Industry); 
        
    }

}