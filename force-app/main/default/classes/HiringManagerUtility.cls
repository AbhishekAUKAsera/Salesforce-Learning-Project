public class HiringManagerUtility {
    public static void createHRRecord(String hrName, String hrCity, String hrPhone, String hrEmail){
        	
        Hiring_Manager__c hr = new Hiring_Manager__c();
        	hr.Name = hrName;
        	hr.Location__c = hrCity;
        	hr.Contact_Number__c = hrPhone;
        	hr.Email_Id__c = hrEmail;
        
        insert hr;
        if(hr.Id != null){
            System.debug('Hiring Manager Record Id is.. ' + hr.Id);
            CreateRelatedPosition(hr);
        }
    }
    public static void CreateRelatedPosition(Hiring_Manager__c hrRecord){
        Position__c pos = new Position__c();
         pos.Position_Name__c = 'QTP Lead';
         pos.Location__c = hrRecord.Location__c;
         pos.HR_Email_Id__c = hrRecord.Email_Id__c;
         pos.Hr_Contact_Number__c = hrRecord.Contact_Number__c;
         pos.Status__c = 'New Position';
         pos.Number_of_Positions__c = 1;
         pos.Open_Date__c = System.today();
         pos.Milestone_Date__c = System.today().AddDays(30);
         pos.Max_Pay__c = 1300000;
         pos.Min_Pay__c = 100000;
         pos.Position_Description__c = 'QTP Automation Test Lead';
         pos.Skills_Required__c = 'QTP Automation, Manual Testing';
        
         pos.Hiring_Manager__c = hrRecord.Id;
        
        insert pos;
        
        if(pos.Id != null){
            System.debug('Position Record is ' + pos.Id);
        }  
    }
}