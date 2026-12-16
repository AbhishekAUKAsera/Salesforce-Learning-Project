@isTest
public class contactBatchUnitTest {
    @Testsetup
    Public static void setupData(){
        Account acc = TestUtility.prepareAccount('SFDCPanther');
        insert acc;
        
        List<Contact> conlist = TestUtility.prepareContact(acc.Id, 'Abhi', 'Kasera', 50);
        insert conlist;
    }
    
    Public static testmethod void ContactBatchTest(){
        Test.startTest();
        //Batch class should not be called or execute more than once in test class otherwise test case will failed.
          Id batchId = Database.executeBatch(new ContactBatch(), 55);
        Test.stopTest();
    }

}