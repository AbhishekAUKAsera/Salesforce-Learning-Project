public class AccountsHelper {
    public void CreateNewAccount(){
        Account acc = new Account();
        acc.Name = 'Indore Thadi';
        acc.Rating = 'Hot';
        acc.Industry = 'Finance';
        acc.AnnualRevenue = 7800000;
        acc.Type = 'Customer - Direct';
        acc.Phone = '1111111111111111';
        acc.Active__c = 'Yes';
        
        insert acc;
        
        if(acc.Id != null){
            Case cs = new Case();
            cs.Subject = 'My Samsung Galaxy s29 is not working';
            cs.Description = 'The System was Faulty';
            cs.Priority = 'High';
            cs.Status = 'New';
            cs.Origin = 'Phone';
            
            cs.AccountId = Acc.Id;
            
            Insert cs;
            
            if(cs.Id != null){
                System.debug('Case inserted With Id ' + cs.Id);
            }
        }
    }
}