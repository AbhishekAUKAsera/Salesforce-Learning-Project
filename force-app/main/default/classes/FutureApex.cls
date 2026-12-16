/*
Use Case: In Source If i changed the Phone number of Account with the Same Phone number it will search for the contact in Target org and pull that Contact
 from the target org to source org.
*/
//https://www.youtube.com/watch?v=kkZYmyI8NZU&list=PLAtXxLGjeJTqxLAWbLvwpqHogbljE2sUe&index=7
//Fetching the Contact from source Org and expose it to Target Org
//Source Org: abhishek@ksolves.com(chrome)
//Target Org: abhi@bharatpur.com (Opera)
public class FutureApex {
  @Future(Callout=true)
  public static void futureCallout(List<Id> accId) {
    if (accId.size() > 0) {
      for (Account acc : [
        SELECT Id, Name, Phone
        FROM Account
        WHERE Id IN :accId
      ]) {
        Http http = new Http();
        HttpRequest req = new HttpRequest();
        req.setMethod('GET');
//in source org whatever phone has changed i am sending it to target org with the below line and this url mapping is coming from target org..
        req.setEndPoint(
          'callout:Sf_Named_Cred/services/apexRest/DataAvailable?phn='+ acc.Phone
        );
        HttpResponse res = http.send(req);
        System.debug('Status code is ' + res.getStatusCode());
        if (res.getStatusCode() == 200) {
          System.debug('Success ' + res.getBody());
        }
      }
    }
  }
}