Global class FutureMethodClass {
    public static void InsertHiringManager(String username){
        Hiring_Manager__c hr = new Hiring_Manager__C();
        hr.Name = 'Raj Kumar';
        hr.Location__c = 'Bangalore';
        hr.Contact_Number__c = '9356820200';
        hr.Email_Id__c = 'abhishek.a.kasera@accenture.com';
        
        insert hr;
        if(hr.Id != null){
            System.debug('Hiring Manager Record Id is ' + hr.Id);
        }
        DeactivateUserRecord(username);
    }
   @Future
    Global static void DeactivateUserRecord(String userNameValue){
        User userToDeactivate = [SELECT Id, username, isActive FROM User WHERE username =: userNameValue and
                                isActive = true Limit 1];
        if(userToDeactivate != null){
            userToDeactivate.isActive = false;
            
            update userToDeactivate;
        }
    }
}