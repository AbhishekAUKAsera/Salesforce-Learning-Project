@isTest
public class UpdateContactDetailsBatchTest {
    static testMethod void TestContactBatch(){
        List<Contact> lstContact = new List<Contact>();
        for(Integer counter=1; counter < =3; counter++){
            Contact con = new Contact();
            con.FirstName = 'Ram';
            con.LastName = 'Shyam';
            con.Title = 'Dr';
            Con.Phone = '36383939';
            con.Fax = '738394030';
            
            lstContact.add(con);
        }
        if(!lstContact.isEmpty()){
            insert lstContact;
        }
        Test.startTest();
        UpdateContactDetailsBatch upcon = new UpdateContactDetailsBatch();
        Database.ExecuteBatch(upcon);
        Test.stopTest();
    }
}