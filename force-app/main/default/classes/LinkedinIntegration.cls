public class LinkedinIntegration {
    public static String loginToLinkedin(){
        Http http = new Http();
        
        HttpRequest request = new HttpRequest();
        request.setMethod('GET');
        request.setEndpoint('callout:LinkedIn/v2/me');
        
        HttpResponse response  = Http.send(request);
        System.debug('Response Body: ' + response.getBody());
        System.debug('Response Status Code: ' + response.getStatusCode());
        
        Map<String, Object> result = (Map<String, Object>)JSON.deserializeUntyped(response.getBody());
        String Loginid = (String)result.get('id');
        System.debug('LoginId ' + LoginId);
        return Loginid;
    }
    public static void PostOnLinkedIn(String Message){
        //Rest is a stateless it doesnot remember the output of method into another so we are storing it into another variable.
        String LoginId = loginToLinkedin();
        postMessage(LoginId, Message);
    }
    public static void postMessage(String loginId, String PostMessage){
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setMethod('POST');
        request.setHeader('X-Restli-Protocol-Version', '2.0.0');
        request.setHeader('Content-type', 'application/json');
        String authorId = 'urn:li:person:' + loginId;
        
        String LinkedInBody = '{ ' + 
    ' 								"author": " ' + authorId + ' ", ' +
    ' 								"lifecycleState": "PUBLISHED", ' +
    ' 								"specificContent": { ' +
     '   									"com.linkedin.ugc.ShareContent": { ' +
          '  								"shareCommentary": { ' + 
            '    								"text": " ' + postMessage + '" ' +
           ' 											}, ' + 
           ' 						"shareMediaCategory": "NONE" ' +
        '} ' +
    '}, ' +
   ' "visibility": { ' +
      '  "com.linkedin.ugc.MemberNetworkVisibility": "PUBLIC" ' +
   ' } ' +
'} ';
        request.setBody(LinkedInBody);
        request.setEndpoint('callout:LinkedIn/v2/ugcPosts');
        
        HttpResponse response = http.send(request);
        System.debug('RESPONSE ' + response.getBody());
        System.debug('RESPONSE STATUS CODE ' + response.getStatusCode());
    }
}