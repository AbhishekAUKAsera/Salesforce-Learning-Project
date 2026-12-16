public with sharing class Animals 
{
    @AuraEnabled
    public static string fetchAnimals()
    {
        Http http = new Http();
        HttpRequest request = new HttpRequest();

        request.setEndpoint('callout:AnimalCreds');
        request.setMethod('GET');
        HttpResponse response = http.send(request);
        if(response.getStatusCode() == 200)
        {
            return response.getBody();
        }
        return null;
    }
    
}