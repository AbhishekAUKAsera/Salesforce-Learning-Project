@isTest
public class WebserviceConsumer_Mock implements HttpCalloutMock {
    
    public HttpResponse respond(HttpRequest req){
        HttpResponse res = new HttpResponse();
        if(req.getEndPoint() == 'https://reqres.in/api/users/2'){
            res.setStatusCode(200);
            res.setBody('Callout Response Body');
        } 
        else if(req.getEndPoint() == 'https://reqres.in/api/users/3'){
            res.setStatusCode(400);
            res.setBody('Error');
        } 
        return res;
    }
}