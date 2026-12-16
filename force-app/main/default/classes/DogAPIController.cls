public with sharing class DogAPIController 
{
    @AuraEnabled
    public static string fetchRandomDog()
    {
        Http http = new HTTP();
        HttpRequest request = new HttpRequest();

        request.setEndPoint('callout:Dog_API');
        request.setMethod('GET');
        HttpResponse response = http.send(request);
        if(response.getStatusCode() == 200)
        {
            return response.getBody();
        }
        return null;
    }   
}