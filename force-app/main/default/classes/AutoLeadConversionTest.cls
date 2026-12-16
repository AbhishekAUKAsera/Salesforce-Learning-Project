@isTest
public class AutoLeadConversionTest {

    static testmethod void TestAutoLeadConversionProcess(){
        
        List<Lead> lstLeads = new List<Lead>();
        
        Lead ldRecord = new Lead();
        ldRecord.FirstName = 'Test';
        ldRecord.LastName = 'Lead Record';
        ldRecord.Company = 'Testing';
        ldRecord.Title = 'Sales Head';
        ldRecord.Phone = '9964900031';
        ldRecord.Fax = '8845389000';
        ldRecord.Rating = 'Hot';
        ldRecord.Industry = 'Banking';
        ldRecord.AnnualRevenue = 6739000;
        ldRecord.Status = 'Open - Not Contacted';
        ldRecord.City = 'Hyderabad';
        
        insert ldRecord;
        
        //update the lead record
        ldRecord.Status = 'closed - converted';
        
        update ldRecord;
        
        lstLeads.add(ldRecord);
        LeadHandler.AfterUpdate(lstLeads);
    } 
}