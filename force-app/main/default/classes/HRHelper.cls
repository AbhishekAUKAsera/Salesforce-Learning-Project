public class HRHelper {

    public static void CreateHrRecord(String hrName, String hrCity, String hrPhone, String hrEmail){
        Hiring_Manager__c hr = new Hiring_Manager__c();
            hr.Name = hrName;
            hr.Location__c = hrCity;
            hr.Contact_Number__c = hrPhone;
            hr.Email_Id__c = hrEmail;
        
        insert hr;
        
        if(hr.Id != null){
            System.debug('Hr Record Id is ' + hr.Id);
            CreateRelatedPosition(hr);
        }
    }
    public static void CreateRelatedPosition(Hiring_Manager__c hr){
        Position__c pos = new Position__c();
        	pos.Position_Name__c = 'QTP Lead';
        	pos.HR_Email_Id__c = hr.Email_Id__c;
        	pos.Hiring_Manager__c = hr.Id;
        	pos.Hr_Contact_Number__c = hr.Contact_Number__c;
        	pos.Location__c = hr.Location__c;
            pos.Status__c = 'Existing Position';
        	pos.Open_Date__c = System.today();
        	pos.Milestone_Date__c = System.today().AddDays(30);
        	pos.Min_Pay__c = 7000000;
        	pos.Max_Pay__c = 74940033;
        
        	pos.Hiring_Manager__c = hr.Id;
        
        insert pos;
        
        if(pos.Id != null){
            System.debug('Position Created With ID ' + pos.Id);
        }
    }
}