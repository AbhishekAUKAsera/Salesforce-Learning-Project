public class Util {
    @future
    Public static void insertUserWithRole(String uname, String al, String em, String lname){
        
        Profile p = [Select id from Profile where Name = 'Chatter Free User'];
        UserRole r = [Select id from UserRole where Name='COO'];
        
        User u = new User(alias=al, email = em, emailEncodingKey='UTF-8', lastName=lname, LanguageLocaleKey='en_US', localesidKey='en_US',
           profileId = p.Id, userroleId = r.Id, TimeZoneSidKey = 'America/Los_Angeles', username = uname);
        
        insert u;    
    }
    Public static void insertUserWithNoRole(String uname, String al, String em, String lname){
        
        Profile p = [Select id from Profile where Name = 'Chatter Free User'];
        User u = new User(alias=al, email = em, emailEncodingKey='UTF-8', lastName=lname, LanguageLocaleKey='en_US', localesidKey='en_US',
           profileId = p.Id, TimeZoneSidKey = 'America/Los_Angeles', username = uname);
        
        insert u;    
    }

}