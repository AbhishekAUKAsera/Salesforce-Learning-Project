@isTest
public class MyApiCalloutTest {
    
    @isTest
     public static void testFetchDataFromAPI() {
              System.Test.setMock(HttpCalloutMock.class, new MyApiCalloutMock());
        
        String result = MyApiCallout.fetchDataFromAPI();
     
        System.assertEquals('{"id":563, "name": "Colorado machines"}', result);
    }
}