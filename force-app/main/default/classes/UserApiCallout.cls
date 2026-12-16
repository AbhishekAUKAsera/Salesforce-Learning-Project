public with sharing class UserApiCallout {
  @Future(Callout=true)
  public static void getUserData() {
    try {
      // Create a new HTTP request
      HttpRequest req = new HttpRequest();
      req.setEndPoint('https://jsonplaceholder.typicode.com/users/1');
      req.setMethod('GET');

      //Create an HTTP Object to send the Request
      Http http = new Http();
      HttpResponse res = http.send(req);
      if (res.getStatusCode() == 200) {
        String responsebody = res.getBody();
        System.debug('Response ' + responsebody);
      } else {
        System.debug('Error ' + res.getStatus());
      }
    } catch (Exception e) {
      System.debug('Exception ' + e.getMessage());
    }
  }
  @Future(callout=true)
  public static void getUserDataUsingNamedCredential() {
    try {
      HttpRequest req = new HttpRequest();
      req.setEndPoint('callout:My_APICredential/users/1');
      req.setMethod('GET');

      Http http = new Http();
      HttpResponse res = http.send(req);

      if (res.getStatusCode() == 200) {
        String responseBody = res.getBody();
        System.debug('Response: ' + responseBody);
      } else {
        System.debug('Error: ' + res.getStatus());
      }
    } catch (Exception e) {
      System.debug('Exception: ' + e.getMessage());
    }
  }
}