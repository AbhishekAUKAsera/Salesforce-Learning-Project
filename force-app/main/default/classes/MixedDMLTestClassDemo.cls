@isTest
private class MixedDMLTestClassDemo {
    static testmethod void mixedDMLExample(){
        User u;
        
        Account acc = new Account(name='Tidal Wave Technologies');
        insert acc;
        
        User thisuser = [Select id From User where id =: UserInfo.getUserId()];
        
        System.runAs(thisuser){
            Profile p = [SELECT Id FROM Profile WHERE Name='Standard User'];
            UserRole r = [SELECT Id FROM UserRole WHERE Name='CEO'];
            
            USer usr = new USer(alias='apexs', email='abhishek6966@gmail.com', emailencodingkey='UTF-8', lastname='Hours', 
                                languagelocalekey='en_US', localesidkey='en_US', profileId=p.Id, userroleid=r.Id, timezonesidkey='America/Los_Angeles',
                                username='abhi@aubank.com');
            insert usr;
        }
    }
}