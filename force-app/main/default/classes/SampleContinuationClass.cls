public with sharing class SampleContinuationClass 
{
    // Callout endpoint as a named credential URL
    // or, as shown here, as the long-running service URL
    Private static final String LONG_RUNNING_SERVICE_URL = 'https://dog.ceo/api/breeds/image/random';

    //Action Method
    @AuraEnabled(continuation=true cacheable=true)
    public static object startRequest()
    {
        // Create continuation. Argument is timeout in seconds.
        Continuation con = new Continuation(40);
        //set callback method
        con.continuationMethod = 'ProcessResponse';
        // Set state
        con.state='Hello, World!';
        // Create callout request
        HttpRequest req = new HttpRequest();
        req.setMethod('GET');
        req.setEndpoint(LONG_RUNNING_SERVICE_URL);
        // Add callout request to continuation
        con.addHttpRequest(req);
        // Return the continuation
        return con;
    }

    //Callback Method
    @AuraEnabled(cacheable=true)
    Public static object ProcessResponse(List<String> labels, Object state)
    {
        //Get the Response by using the unique label
        HttpResponse response = continuation.getResponse(labels[0]);
        // Set the result variable
        String result = response.getBody();
        return result;

    }
}