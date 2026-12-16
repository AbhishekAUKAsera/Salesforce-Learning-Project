@isTest
private class WeatherServiceTestStaticResource {
    
    public class MockWeatherCalloutFromStaticResource implements HttpCalloutMock{
        public HttpResponse respond(HttpRequest req){
            StaticResource resource = [SELECT Body FROM StaticResource WHERE Name = 'MockWeatherResponse'];
            String JsonResponse = resource.Body.ToString();
            
            HttpResponse mockResp = new HttpResponse();
            mockResp.setStatusCode(200);
            mockResp.setBody(JsonResponse);
            return mockResp;
        }
    }
    @isTest
    static void testWeatherService(){
        Test.setMock(HttpCalloutMock.class, new MockWeatherCalloutFromStaticResource());
        String result = WeatherService.getWeather('Bharatpur');
        // validating the response
        //System.assert(result.contains(‘28°C’), ‘Expected temperature not found’);
        //System.assert(result.contains(‘Cloudy’), ‘Expected weather condition not found’);
    }
}