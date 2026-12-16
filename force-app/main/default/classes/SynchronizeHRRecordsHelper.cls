public class SynchronizeHRRecordsHelper {
	 // This method is used to get the Access Token, by authorizing with "Salesforce Authorization Server".
    Public static string GetAccessToken()
    {
        //These are Provider Organization Details..
        string accessTokenValue;
        string clientID = '3MVG9LBJLApeX_PAD2f4h0ULoW8x6MeHfouVm10UC5yHiGABP_JvfgVZs5yje.Edh_69KxtDyVfcl2Ag_uFBx';
        string clientSecret = '0DEECE77540BA3F52DD12DB3237C624AEA3BC3E29CF0F27B4D58D2A89A643476';
        string userName = 'abhi@bharatpur.com';
        string passWord = 'B4yuvk2UQnEtlQJlgeS2XlUShh8TpWrEeA9fmpMQ';
        string oAuthEndPointURL = 'https://login.salesforce.com/services/oauth2/token';
        
        string requestBody = 'grant_type=password&client_id='+clientID+
                                                        '&client_secret='+clientSecret+
                                                        '&username='+userName+
                                                        '&password='+passWord;
        
        HttpRequest cRequest = new HttpRequest();
        
                cRequest.setBody(requestBody);
                cRequest.setMethod('POST');
                cRequest.setEndpoint(oAuthEndPointURL);
        
        HttpResponse cResponse = new HttpResponse();
        
        Http cHttp = new Http();
        
        cResponse = cHttp.send(cRequest);
        
        System.debug('cResponse.getBody() ' + cResponse.getBody());
        
        // Parse the JSON Response and get the Access Token..
        System.JSONParser cParser = System.JSON.createParser(cResponse.getBody());
        While(cParser.nextToken() != null)
        {
            if(cParser.getCurrentToken() == System.JSONToken.START_OBJECT)
            {
                cParser.nextToken();
            }
            if(cParser.getCurrentToken() == System.JSONToken.FIELD_NAME && cParser.getText() == 'access_token')
            {
                cParser.nextToken();
                accessTokenValue = cParser.getText();
            }
        }
        return accessTokenValue;
    }
    
    //This method is used to invoke the Actual WebService, To Synchronize the HR Records into the PRovider.
    @Future(callout=true)
    Public static void SyncHRRecords(String hrRecordDetails){
        String accessToken;
        
        if(hrRecordDetails != null && hrRecordDetails != ''){
            accessToken = GetAccessToken();
            
            //Write the code to invoke the Actual Webservice by Connecting to the Resource Server.
            String hrEndPointURL = 'https://accenture-sitapura-dev-ed.my.salesforce.com/services/apexRest/HiringManagerService';
            
            Http hrHttp = new Http();
            
            HttpRequest hrRequest = new HttpRequest();
            
                hrRequest.setBody(hrRecordDetails);
                hrRequest.setMethod('POST');
                hrRequest.setEndpoint(hrEndPointURL);
                hrRequest.setHeader('Authorization', 'OAuth ' + accessToken);
                hrRequest.setHeader('Content-Type', 'application/json');
            
            HttpResponse hrResponse = new HttpResponse();
            hrResponse = hrHttp.send(hrRequest);
            System.debug('HR Record Insertion Status ' + hrResponse.getBody());   
        }
    }
}