@RestResource(URLMapping='/HiringManagerService/*')
Global class HiringManagerRecordsService {
	
    @HttpPost()
    Global static String InsertNewHRRecord(String hrName, String hrCity, String hrPhone, String hrEmail){
        Hiring_Manager__c hrRecord = new Hiring_manager__c();
        	hrRecord.Name = hrName;
        	hrRecord.Location__c = hrCity;
        	hrRecord.Contact_Number__c = hrPhone;
        	hrRecord.Email_Id__c = hrEmail;
        
        insert hrRecord;
        
        return 'Inserted';
    }
}