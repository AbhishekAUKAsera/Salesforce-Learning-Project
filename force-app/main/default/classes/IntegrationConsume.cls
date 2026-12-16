public with sharing class IntegrationConsume {
    public static void Callout() {
        Http http = new Http();
        HttpRequest req = new HttpRequest();
        req.setMethod('GET');
        req.setEndpoint('callout:Sf_Named_Cred/services/apexrest/DataAvailable');
        HttpResponse res = http.send(req);
        System.debug('Status Code ' + res.getStatusCode());
        if(res.getStatusCode() == 200){
            System.debug('This is data ' + res.getBody());
        }
    }
}