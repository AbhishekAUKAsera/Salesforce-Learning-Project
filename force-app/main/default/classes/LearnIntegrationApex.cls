//https://www.youtube.com/watch?v=pwZAnCAQqQ4&list=PLAtXxLGjeJTqxLAWbLvwpqHogbljE2sUe&index=2
public class LearnIntegrationApex {
  public static void makeCallout() {
    Http http = new Http();
    HttpRequest req = new HttpRequest();
    req.setEndpoint('https://global-warming.org/api/temperature-api');
    req.setMethod('GET'); //As we need to get the data in salesforce from External system we will use GET Method..
    HttpResponse res = http.send(req);

    if (res.getStatusCode() == 200) {
      System.debug('Made a Callout to External System ' + res.getBody());
    }
  }
  public static void makeCalloutUsingNamedCredentials() {
    Http http = new Http();
    HttpRequest req = new HttpRequest();
    //Global_Warming_Named hold the url -> https://global-warming.org then after that /api/temperature-api..
    req.setEndpoint('callout:Global_Warming_Named/api/temperature-api');
    req.setMethod('GET'); //As we need to get the data in salesforce from External system we will use GET Method..
    HttpResponse res = http.send(req);

    if (res.getStatusCode() == 200) {
      System.debug('Made a Callout to External System ' + res.getBody());
    }
  }
  /*
  Suppose we need to get data from  External System but in this case to get the data from external System first we need to login into that external system then only 
  we can get the data then in that case Salesforce Integration with Authentication comes into the picture.

  to login in external system Append ?apikey=339330ababa749d389037a7ab1345387 in the End point url
  */
  public static void makeCalloutToSpoonacular() {
    Http http = new Http();
    HttpRequest req = new HttpRequest();
    req.setEndPoint(
      'https://api.spoonacular.com/recipes/random?apiKey=339330ababa749d389037a7ab1345387'
    );
    req.setMethod('GET');
    HttpResponse res = http.send(req);
    //if we receive ths status code as 401 that means the it lacks valid authentication we need to login into that external system.for that we require valid API Key..
    System.debug('This is Status Code ' + res.getStatusCode());
    if (res.getStatusCode() == 200) {
      System.debug('Response from Spoonacular API is ' + res.getBody());
    }
  }
}