@isTest
public class LeadHandlerTest {

    static testmethod void TestLeadHandler(){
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
        ldRecord.Status = 'Closed-Converted';
        ldRecord.City = 'Hyderabad';
        
        lstLeads.add(ldRecord);
        
        if(!lstLeads.isEmpty()){
            insert lstLeads;
            
            LeadHandler.AfterUpdate(lstLeads);
        }

    }
}