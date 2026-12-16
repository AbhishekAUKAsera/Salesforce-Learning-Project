@isTest
public class MyApiCalloutMock implements HttpCalloutMock {
    
    public HTTPResponse respond(HTTPRequest req) {
        HttpResponse res = new HttpResponse();
        res.setStatusCode(200);  
        res.setHeader('Content-Type', 'application/json');
        
        // Mock Response Body
        String mockResponseBody = '{"id": 563, "name": "Colorado Machines"}';
        res.setBody(mockResponseBody);
        return res;
    }
}