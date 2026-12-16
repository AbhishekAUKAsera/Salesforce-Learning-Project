public class NamedCredExample {
    
    Public static string NamedCredMethod(){
        Http NewReq = new Http();
        HttpRequest request = new HttpRequest();
       // request.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionId());
        request.setEndpoint('callout:Jayakrishna_Sfdc_Blog');
        request.setMethod('GET');
        request.setTimeout(6000);
        
        HttpResponse httpresponse = NewReq.send(request);
        String body = httpresponse.getBody();
       // System.debug('RESPONSE ' + body);
        return body;
        
    }

}