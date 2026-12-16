@isTest
public class FutureMethodClassTest {
    static TestMethod void TestFutureMethods(){
        Profile adminProfile = [SELECT Id FROM Profile WHERE Name = 'System Administrator' LIMIT 1];
		String profileId = adminProfile.Id;
        User u = new User();
        u.FirstName = 'Yuvan';
        u.LastName = 'Kasera';
        u.Alias = 'yuvi';
        u.Email = 'yuvan@gmail.com';
        u.Username = 'yuvan@hotmail.com';
        u.IsActive = true;
        u.TimeZoneSidKey = 'America/New_York';
        u.LocaleSidKey = 'en_US';
        u.EmailEncodingKey = 'UTF-8';
        u.LanguageLocaleKey = 'en_US';
        u.ProfileId = profileId;
        
        Insert u;
        
        FutureMethodClass.InsertHiringManager(u.Username);
    }
}