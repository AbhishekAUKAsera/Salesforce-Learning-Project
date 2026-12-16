public class MixedDMLErrorDemo {
    public static void myMethod(){
        Account a = new Account(name='Bombay Dyeing Manufacturing And Company Ltd');
        insert a;
        /* 
profile p = [Select id From Profile where name = 'Standard User'];
UserRole r = [SELECT Id FROM UserRole WHERE Name='CEO'];
User usr = new User(alias = 'apexs', email='abhishek6966@gmail.com', emailencodingkey='UTF-8', lastname='Hours',
languagelocalekey='en_US', localesidkey='en_US', profileid=p.Id, userroleid=r.Id, timezonesidkey='America/Los_Angeles',
username='apexhours@apexhours.com');
insert usr;*/
        UtilFutureDemo.insertUser();
        
    }
    
}