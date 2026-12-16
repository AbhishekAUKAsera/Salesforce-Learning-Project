public class GlobalSearchRecordsController {

   public string searchText{get;set;}
   public List<Account> lstAccounts{get; set;}
   public List<Contact> lstContacts{get; set;}
   public List<Lead> lstLeads{get; set;}
   public List<Position__c> lstPositions{get; set;}
   
   public void SearchRecords(){
       lstAccounts = new List<Account>();
       lstContacts = new List<Contact>();
       lstLeads = new List<Lead>();
       lstPositions = new List<Position__c>();
       if(searchText != null && searchText != ''){
           
           String searchQuery = 'FIND ' + '\'' + searchText + '*' + '\''+ ' IN ALL FIELDS RETURNING ' + 
                                 'Account(Id, Name, Rating, industry, annualRevenue, phone, fax, type, ownership, active__c), ' + 
                                 'Contact(Id, Firstname, LastName, email, title, phone, fax, mailingcity, mailingcountry, mailingstate), ' + 
                                 'Lead(Id, firstname, lastname, email, title, phone, fax, rating, status, industry, annualrevenue, company),' + 
                                 'Position__c(Id, name, location__C, hr_contact_number__C, Status__c, Max_Pay__c, milestone_date__c)';
                                 
           List<List<Sobject>> lstRecords = Search.Query(searchQuery);
           lstAccounts = (List<Account>)lstRecords.get(0);
           lstContacts = (List<Contact>)lstRecords.get(1);
           lstLeads = (List<Lead>)lstRecords.get(2);
           lstPositions = (List<Position__c>)lstRecords.get(3);
       }
   }
   
}