public with sharing class MyApiCallout {
  public static String FetchDataFromApi() {
    Http http = new Http();
    HttpRequest request = new HttpRequest();
    request.setEndPoint('https://salesforcefaqs.com/apex/');
    request.setMethod('GET');
    request.setHeader('content-type', 'application/json');

    HttpResponse response = http.send(request);

    if (response.getStatusCode() == 200) {
      return response.getBody();
    } else {
      return 'Error: ' + response.getStatus();
    }
  }
}