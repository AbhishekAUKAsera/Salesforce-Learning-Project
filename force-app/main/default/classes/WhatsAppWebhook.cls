@RestResource(urlMapping='/whatsapp/webhook/v1/*')
global class WhatsAppWebhook {
    
    private static Final String SIGNATURE_VALID_MESSAGE = 'Signature Verified';
    private static Final String SIGNATURE_NOT_VALID_MESSAGE = 'Signature could not be Verified';
    
    @HttpGet
    global static void doGet(){
        RestResponse response = RestContext.Response; //response that will be sending back
        RestRequest request = RestContext.Request; //request that we will be receiving.
        if(request.params.get('hub.verify_token') == 'WHATSAPPTOKEN'){
            response.responseBody = Blob.valueOf(request.params.get('hub.challenge'));
        }   
    }
    @HttpPost //POST
    global static void doPost(){
        //Here we are sending Response back to facebook whether there is error or success in response.
        RestResponse response = RestContext.response;
        response.addHeader('Content-Type', 'application/json');
        //this below line will give us the String format of response that user has replied or send
        String responseString = RestContext.request.requestBody.toString();
        //here we are fetching the headers because the signature we will get under the headers.(x-hub-signature-256)
        Map<String, String> headers = RestContext.request.headers;
        String responseValid = validateWhatsAppSignature(RestContext.request, responseString);
        //validateWhatsAppSignature accepts 2 parameter request receving and response receiving.
        
        if(responseValid == SIGNATURE_VALID_MESSAGE){
            System.debug(System.LoggingLevel.DEBUG, 'Headers Response From WhatsApp \n ' + JSON.serialize(headers));
           	System.debug(System.LoggingLevel.DEBUG, 'Response From WhatsApp \n ' + responseString); 
        }
        else{
            response.responsebody = Blob.valueOf('{success:false, event:"Unknown", "message:" ' + responseValid+' "}');
            response.statusCode = 401;
            return;
        }
        response.statusCode = 200;
        response.responseBody = Blob.valueOf('{success:true, event:"success"}');
    }
    private static String validateWhatsAppSignature(RestRequest request, String responseString){
        Map<String, String> headers = request.headers;
        String WhatsAppSignature = headers.get('X-Hub-Signature-256');
        //It is the request body receiving from whatsapp webhook.
        //Verify the Signature using 'hmacSHA256'.I have the webhook key stored in a Custom Label.
        String WhatsAppPayload = RestContext.request.requestBody.toString();
        String WhatsAppSecret = System.Label.FBAppSecret; //Facebook Application Secret Key
        Blob signedPayload  = Crypto.generateMac('hmacSHA256', Blob.valueOf(WhatsAppPayload), Blob.valueOf(WhatsAppSecret));
        //here hmacSHA256 is a Algorithm Name.
        
        String encodedPayload = 'sha256=' + EncodingUtil.convertToHex(signedPayload);
        //Return status code based on whether signed payload matches or not
        String response = (encodedPayload == WhatsAppSignature)? SIGNATURE_VALID_MESSAGE : SIGNATURE_NOT_VALID_MESSAGE;
        return response;
        
    }
    
}