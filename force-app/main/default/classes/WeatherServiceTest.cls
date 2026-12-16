@isTest
private class WeatherServiceTest {
    public class MockWeatherCallout implements HttpCalloutMock {
        public HttpResponse Respond(HttpRequest req){
            HttpResponse mockRes = new HttpResponse();
            mockRes.setStatusCode(200);
            mockRes.setBody('{"temperature" : "30 C" , "condition" : "Sunny"}');
            
            return mockRes;
        }
    }
    
    @isTest
    static void testWeatherService(){
        //instructing the Apex runtime to send the mock Response
        Test.setMock(HttpCalloutMock.class, new MockWeatherCallout());
        // calling the method under test
        String result = WeatherService.getWeather('Bharatpur');
        //Validating the response
        //System.assert(result.contains('30 C'));
    }
}