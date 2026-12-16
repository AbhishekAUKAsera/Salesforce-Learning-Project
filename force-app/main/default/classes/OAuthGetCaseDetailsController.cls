public class OAuthGetCaseDetailsController 
{
    Public string caseRecordID{get;set;}
    Public string accessTokenResponse{get;set;}
    Public string caseDetailsJSON{get;set;}
    
    // Variables for Case Details...
    Public string caseID{get;set;}
    Public string caseNumber{get;set;}
    Public string caseStatus{get;set;}
    Public string caseOrigin{get;set;}
    Public string caseType{get;set;}
    Public string caseReason{get;set;}
    Public string casePriority{get;set;}
    Public string caseSubject{get;set;}
    Public string caseDescription{get;set;}
    
    Public void GetCaseDetails()
    {
        // Invoke the Authorization Server and Get Access Token.
                accessTokenResponse = GetAccessToken();
        System.debug('accessTokenResponse ' + accessTokenResponse); //System.debug dont print Access Token.
        
        // Write the Business Logic to Get Case Details..
                if(accessTokenResponse != null && caseRecordID != null && caseRecordID != '')
            {
                // Write the HTTPRequest to get the Case Details..
              string caseServiceEndPointURL = 'https://testriver-dev-ed.lightning.force.com/services/apexrest/ak_6966/CaseRecordService/?Id='+ caseRecordID;
               // string caseServiceEndPointURL = 'https://testriver-dev-ed.lightning.force.com/services/apexrest/ak_6966/apexrest/CaseRecordService/?Id=' + caseRecordID;
                
                // Prepare the HttpRequest..
                HttpRequest caseRequest = new HttpRequest();
                        caseRequest.setEndpoint(caseServiceEndPointURL);
                        caseRequest.setMethod('GET');
                        caseRequest.setHeader('Authorization', 'OAuth '+ accessTokenResponse);
                		//caseRequest.setHeader('Authorization', 'Bearer ' + accessTokenResponse);
                
                HttpResponse caseResponse = new HttpResponse();
                
                Http caseHttp = new Http();
                caseResponse = caseHttp.send(caseRequest);
                System.debug('caseResponse at 40: ' + caseResponse);
                caseDetailsJSON = caseResponse.getBody();
                System.debug('caseDetailsJSON at 42: ' + caseDetailsJSON);

                // Parse the Content and display the values on the Visualforcrce page..
                system.JSONParser cParser = System.JSON.createParser(caseDetailsJSON);
                
                While(cParser.nextToken() != null)
                {
                        if(cParser.getText() == 'Id')   
                    {
                        cParser.nextToken();
                        caseID = cParser.getText();
                    }
                    if(cParser.getText() == 'CaseNumber')
                    {
                        cParser.nextToken();
                        caseNumber = cParser.getText();
                    }
                    if(cParser.getText() == 'Status')
                    {
                        cParser.nextToken();
                        caseStatus = cParser.getText();
                    }
                    if(cParser.getText() == 'Type')
                    {
                        cParser.nextToken();
                        caseType = cParser.getText();
                    }
                    if(cParser.getText() == 'Priority')
                    {
                        cParser.nextToken();
                        casePriority = cParser.getText();
                    }
                    if(cParser.getText() == 'Origin')
                    {
                        cParser.nextToken();
                        caseOrigin = cParser.getText();
                    }
                    if(cParser.getText() == 'Reason')
                    {
                        cParser.nextToken();
                        caseReason = cParser.getText();
                    }
                    if(cParser.getText() == 'Subject')
                    {
                        cParser.nextToken();
                        caseSubject = cParser.getText();
                    }
                    if(cParser.getText() == 'Description')
                    {
                        cParser.nextToken();
                        caseDescription = cParser.getText();
                    }
                }                
            }
    }
    
    // This method is used to get the Access Token, by authorizing with "Salesforce Authorization Server".
    Public string GetAccessToken()
    {
        //These are PRovider ORganization Details..
        string accessTokenValue;
        string clientID = '3MVG9LBJLApeX_PAD2f4h0ULoW8x6MeHfouVm10UC5yHiGABP_JvfgVZs5yje.Edh_69KxtDyVfcl2Ag_uFBx';
        string clientSecret = '0DEECE77540BA3F52DD12DB3237C624AEA3BC3E29CF0F27B4D58D2A89A643476';
        string userName = 'abhi@bharatpur.com';
        string passWord = '5yearsbanking7eTjOgplJZn9vgkVDXFeOI0c';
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
}