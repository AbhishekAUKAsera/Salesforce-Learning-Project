public class CustomSobjectDemo {
    
    public static void CreatePosition(){
        Position__c pos = new Position__c();
        pos.Position_Name__c = 'Mulesoft Developer';
        pos.Hiring_Manager__c = 'a19J10000007EQOIA2';
        pos.HR_Email_Id__c = 'abhishek.kasera@aubank.in';
        pos.Location__c = '';
        pos.Max_Pay__c = 5383939;
        pos.Milestone_Date__c = System.today().AddDays(90);
        
        insert pos;
        
    }
    public static void CreatePositionsWithHr(){
        Hiring_Manager__c hr = new Hiring_Manager__c();
        hr.Contact_Number__c = '112233445566';
        hr.Email_Id__c = 'hr@gmail.com';
        hr.Name = 'Name hai tera Tera';
        hr.Location__c = 'Gurgaon';
        
        insert hr; 
        
        Position__c pos = new Position__c();
        pos.Position_Name__c = 'Mulesoft Developer';
        pos.Hiring_Manager__c = hr.Id;
        pos.HR_Email_Id__c = 'abhishek.kasera@aubank.in';
        pos.Location__c = 'Gurgaon';
        pos.Max_Pay__c = 5383939;
        pos.Milestone_Date__c = System.today().AddDays(90);
        
        insert pos;
    }

}