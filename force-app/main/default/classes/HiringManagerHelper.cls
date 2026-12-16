public class HiringManagerHelper {
    public static void createRecruiterRecords(Integer MaxRecords){
        if(MaxRecords > 0){
            for(integer counter = 1; counter <= MaxRecords; counter++){
                Hiring_Manager__c hr = new Hiring_Manager__c();
                hr.Name = 'Sample HR' + counter;
                hr.Location__c = 'Chennai';
                hr.Email_Id__c = 'samplehr'+counter+'@gmail.com';
                hr.Contact_Number__c = '7363738882';
                
                insert hr;
                
                if(hr.Id != null){
                    System.debug('Record Inserted Successfully With Record Id ' + hr.Id);
                }
            }
        }
    }
}