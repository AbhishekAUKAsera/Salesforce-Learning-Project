@isTest
public class UpdateContactMailingAddressTest {

    @isTest
    public static void testAddressCopy(){
        List<Account> accList = new List<Account>();
        List<Contact> conList = new List<Contact>();
        
        for(integer i = 0; i < 5; i++){
            Account acc = new Account(Name='Test'+i, billingCity='New York', BillingCountry='USA');
            accList.add(acc);
        }
        insert accList;
        
        for(Account acc : accList){
            Contact con = new Contact();
            con.LastName = 'test';
            con.AccountId = acc.Id;
            conList.add(con);
        }
        insert conList;
        
        Test.startTest();
            UpdateContactMailingAddress accProcess = new UpdateContactMailingAddress();
            Id batchId = Database.executeBatch(accProcess);
        Test.stopTest();
        
        Integer countedContact = [SELECT Count() FROM Contact WHERE MailingCity = 'New York'];
        System.assertEquals(5, countedContact);
        
    }
}