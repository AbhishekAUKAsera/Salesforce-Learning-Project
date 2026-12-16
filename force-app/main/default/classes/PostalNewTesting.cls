public with sharing class PostalNewTesting {
    @AuraEnabled
    public static String postOfficeByPincode(string pincode){
        String EndPoint = 'https://api.postalpincode.in/pincode/';
        if(String.isNotBlank(pincode)){
            EndPoint  = EndPoint + pincode;
        }
        Http h = new Http();
        HttpRequest hreq = new HttpRequest();
        hreq.setEndPoint(EndPoint);
        hreq.setMethod('GET');
        hreq.setHeader('content-type', 'application/json');

        HttpResponse hresp = h.send(hreq);
        System.debug('****Hresp-Body*** ' + hresp.getBody());
        System.debug('****Hresp-StatusCode*** ' + hresp.getStatusCode());

        return hresp.getBody();

    }
}