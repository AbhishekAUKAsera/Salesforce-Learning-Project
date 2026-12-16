Global class PositionsQueueable implements System.Queueable{
    /*
     *	1.Constructor name should be same as Class Name
	  	2.Constructor are used to assign the Default values for the class members
	  	3.Constructor should be always Define with Public access specifier
    	4.Constructor does not have any return type even void.
        5.Constructor can have one or more parameters.
     */
    Hiring_Manager__c hrRecord;
    public PositionsQueueable(Hiring_Manager__c hr){
        hrRecord = hr;
    }

    Global void Execute(System.QueueableContext qContext){
        //Write the code to Create a Related Position Record
        Position__c pos = new Position__c();
            pos.Position_Name__c = 'Salesforce Marketing Cloud Consultant';
            pos.Location__c = hrRecord.Location__c;
        	pos.Number_of_Positions__c = 2;
        	pos.Open_Date__c = System.today();
        	pos.Milestone_Date__c = System.today().AddDays(30);
        	pos.Status__c = 'New Position';
        	pos.HR_Email_Id__c = hrRecord.Email_Id__c;
        	pos.Hr_Contact_Number__c = hrRecord.Contact_Number__c;
        	pos.Min_Pay__c = 1400000;
        	pos.Max_Pay__c = 1800000;
        	pos.Passport_Required__c = true;
        	pos.Travel_Required__c = true;
        	pos.Position_Description__c = 'Pos description';
        	pos.Skills_Required__c = 'Pos Skills Required';
        	pos.Hiring_Manager__c = hrRecord.Id;
        
        insert pos;
        if(pos.Id != null){
            System.debug('Position record Inserted with Id ' + pos.Id);
        }
    }
}