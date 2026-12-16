public class AccOpp {   
    
    public static void createAccount() {
        Account acc = new Account();
        acc.Name = 'World Health Organization';
        acc.Active__c = 'Yes';
        acc.BillingCity = 'California';
        acc.BillingCountry = 'United States of America';
        acc.AccountSource =  'Partner Referral';
        acc.Industry = 'Entertainment';
        acc.Type = 'Installation Partner';
        acc.Phone = '7753729038';
        acc.Rating = 'Warm';
        
        try {
            // Insert the single account directly
            insert acc;
            
            // The ID check and debug must happen AFTER the insert
            if(acc.Id != null) {
                System.debug('Account Record ID is: ' + acc.Id);
            }
            
            // Call the opportunity creation method only if account insert succeeds
            createOpp(acc);
            
        } catch(DmlException e) {
            System.debug('An error occurred while creating the Account: ' + e.getMessage());
        }
    }
        
    public static void createOpp(Account acc) {
        List<Opportunity> opportunityCollection = new List<Opportunity>();
        
        for(Integer counter = 1; counter <= 10; counter++) {
            Opportunity opp = new Opportunity();
            opp.Name = 'WHO ' + counter;
            opp.Amount = 12409.90;
            opp.CloseDate = System.today();
            opp.StageName = 'Value Proposition';
            
            // Relating the opportunity record with account record
            opp.AccountId = acc.Id;
            
            // Adding the opportunity to collection
            opportunityCollection.add(opp);
        }
        
        // Checking if the collection is empty or not before inserting
        if(!opportunityCollection.isEmpty()) {
            try {
                insert opportunityCollection;
                System.debug('Successfully inserted ' + opportunityCollection.size() + ' Opportunities.');
            } catch(DmlException e) {
                System.debug('An error occurred while creating Opportunities: ' + e.getMessage());
            }
        }
    }
}