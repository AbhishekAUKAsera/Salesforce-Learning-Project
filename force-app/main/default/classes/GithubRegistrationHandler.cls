//This class is linked with GoogleEmailHandler
global with sharing class GithubRegistrationHandler extends Auth.AuthProviderPluginClass {

    private String customMetadataTypeApiName = 'Github_Provider__mdt';
    public  String redirectUrl; 
    private String key;
    private String secret;
    private String authUrl;  
    private String accessTokenUrl; 
    private String userInfoUrl; 
    private String scope;
   
    //with the help of this method we are getting the fields in the Auth.Provider..
    global String getCustomMetadataType(){
        return customMetadataTypeApiName;
    }
    
    /* Step 1 */
    //Redirect to Github system
    global PageReference initiate(Map<string,string> authProviderConfiguration, String stateToPropagate) { 
    
        //these are the fields of Github_Provider__mdt...
        key         = authProviderConfiguration.get('Consumer_Key__c');
        authUrl     = authProviderConfiguration.get('Auth_URL__c');
        scope       = authProviderConfiguration.get('Scope__c');
        redirectUrl = authProviderConfiguration.get('Callback_URL__c');
//allow_signup = true if user doesnot have an existing account or else it will be false.
        String urlToRedirect = authUrl+'?client_id='+key+'&redirect_uri='+redirectUrl+'&scope='+scope+
                               '&state='+stateToPropagate+'&allow_signup=false';
                               
        PageReference pageRef = new PageReference(urlToRedirect);                    
        return pageRef; 
    } 
    
    /* Step 2 */
    //Get the Access token..
    global Auth.AuthProviderTokenResponse handleCallback(Map<string,string> authProviderConfiguration, Auth.AuthProviderCallbackState state ) { 
        
        // This will contain an optional accessToken and refreshToken 
        key = authProviderConfiguration.get('Consumer_Key__c'); 
        secret = authProviderConfiguration.get('Consumer_Secret__c'); 
        accessTokenUrl = authProviderConfiguration.get('Token_URL__c'); 
        redirectUrl = authProviderConfiguration.get('Callback_URL__c');
        
        Map<String,String> queryParams = state.queryParameters; 
        
        String code = queryParams.get('code'); 
        String sfdcState = queryParams.get('state'); 
        
        
        HttpRequest req = new HttpRequest(); 
        String requestBody = 'client_id='+key+'&client_secret='+secret+'&code='+code
                             +'&redirect_uri='+redirectUrl+'&state='+sfdcState;
        req.setEndpoint(accessTokenUrl); 
        req.setHeader('Accept','application/json'); 
        req.setMethod('POST'); 
        req.setBody(requestBody);
        Http http = new Http(); 
        
        HTTPResponse res = http.send(req); 
        String responseBody = res.getBody(); 
        GitHubWrapper wrapper = (GitHubWrapper)System.JSON.deserialize(responseBody, GitHubWrapper.class);
        
        return new Auth.AuthProviderTokenResponse('GithubRegistrationHandler', wrapper.access_token, 'refreshToken', sfdcState); 
        
    } 
   
   //Getting the user information..            
    global Auth.UserData getUserInfo(Map<string,string> authProviderConfiguration, Auth.AuthProviderTokenResponse response) { 
        userInfoUrl = authProviderConfiguration.get('User_Info_URL__c');
        
        HttpRequest req = new HttpRequest(); 
        
        req.setEndpoint(userInfoUrl); 
        req.setHeader('Content-Type','application/json'); 
        req.setMethod('GET'); 
        req.setHeader('Authorization', 'Bearer '+response.oauthToken);
        Http http = new Http(); 
        HTTPResponse res = http.send(req); 
        
        String responseBody = res.getBody();
        
        GithubUserWrapper userInfo = (GithubUserWrapper)System.JSON.deserialize(responseBody, GithubUserWrapper.class);
        
        List<String> nameInfo = userInfo.name.split(' ');
        
        Map<String,String> attributeMap = new Map<String,String>{'noauth' => 'NOUTHS'};
        
//once we login in salesforce with the help of github this below user will get created..
        Auth.UserData userdata = new Auth.UserData(userInfo.login, nameInfo.get(0), nameInfo.get(1), 
                 userInfo.name, userInfo.email, userInfo.url, userInfo.login, 'en_US', 'Github', null , attributeMap );
        
        System.debug('### userInfo '+userInfo);
        
        /*
            UserData(String identifier, String firstName, String lastName, String fullName, String email, 
                     String link, String userName, String locale, String provider, String siteLoginUrl, 
                     Map<String,String> attributeMap
            )
        */
        
        return userdata;
    } 
    
    
    public class GitHubWrapper {
        public String access_token; 
        public String scope;    
        public String token_type;
        
    }
    
    public class GithubUserWrapper{
        public String login;   
        public Integer id;  
        public String url;  
        public String html_url; 
        public String name; 
        public String company;  
        public String blog; 
        public String location;
        public String email;  
    }

}