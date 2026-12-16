//-> (/services/apexrest/getDataFromOurSystem/) -> from workbench
@RestResource(urlMapping='/getDataFromOurSystem/*')
global class ExposingLearn {
  //Http Methods do not support Parameters
  /*@httpget
  global static List<Contact> getContactData() {
    List<Contact> conList = [SELECT Id, Name FROM contact];
    return conList;
  }*/

  //this if we are passign single or multiple parameters from the workbench url
  ///services/apexrest/getDataFromOurSystem?sfId=0035g00000GLsETAA1- Passing the record id from work bench to salesforce org
  //=> /services/apexrest/getDataFromOurSystem?sfId=003dM000024fBlmQAE&email=victoria.peterson@example.com
  @httpget
  global static List<Contact> getContactData() {
    RestRequest req = RestContext.request;
    Map<String, String> mapOfData = req.params;
    String myRecId = mapOfData.get('sfId');
    String Email = mapOfData.get('email');
    System.debug('Check passed Record ID ' + myRecId);
    List<Contact> conList = [SELECT Id, Name FROM contact WHERE Id = :myRecId AND Email =: Email];
    return conList;
  }
}