public with sharing class WebserviceConsumer {
    public static void consumeGet(){
        HttpRequest req = new HttpRequest();
        HttpResponse res = new HttpResponse();
        Http http = new Http();

        req.setEndPoint('https://reqres.in/api/users/2');
        req.setMethod('GET');

        req.setTimeout(12000);
        res = http.send(req);

        system.debug(res.getBody());
    }
    public static void consumePost(String name, String job){
        HttpRequest req = new HttpRequest();
        HttpResponse res = new HttpResponse();
        Http http = new Http();
        
        req.setHeader('content-type', 'application/json;charset=UTF-8');
        req.setEndpoint('https://reqres.in/api/users');
        req.setMethod('POST');
        
        String body = ' { "name" : " ' + name + ' " , "job" : "' + job + '"}';
        req.setBody(body);
        
        req.setTimeout(120000);
        
        res = http.send(req);
        
        system.debug(res.getBody());
        
        String responseJSON = res.getBody();
    }
}