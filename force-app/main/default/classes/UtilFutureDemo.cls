public class UtilFutureDemo {
    @future
    public static void insertUser(){
        profile p = [Select id From Profile where name = 'Standard User'];
        USerRole r = [Select id from USerRole where name = 'CEO'];
        
        USer usr = new USer(alias='apexs', email='abhishek6966@gmail.com', emailencodingkey='UTF-8', lastname='Hours', 
                            languagelocalekey='en_US', localesidkey='en_US', profileId=p.Id, userroleid=r.Id, timezonesidkey='America/Los_Angeles',
                            username='abhi@aubank.com');
        insert usr;
    }
    
}