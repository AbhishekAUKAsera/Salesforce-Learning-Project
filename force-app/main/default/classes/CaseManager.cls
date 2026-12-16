@RestResource(urlMapping='/Cases/*')
global with sharing class CaseManager {
  @HttpGet
  global static Case getCaseById() {
    RestRequest request = RestContext.request;
    //grab the CaseId from The end of the Url
    System.debug('request.requestURI ' + request.requestURI);
    String CaseId = request.requestURI.substring(
      request.requestURI.lastIndexOf('/') + 1
    );
    Case result = [
      SELECT Id, CaseNumber, Subject, Status, Origin, Priority
      FROM Case
      WHERE Id = :CaseId
    ];
    return result;
  }
  @HttpPost
  global static Id CreateCase(
    String subject,
    String status,
    String origin,
    String priority
  ) {
    Case thisCase = new Case(
      Subject = subject,
      Status = status,
      Origin = origin,
      Priority = priority
    );
    insert thisCase;
    return thisCase.Id;
  }
  @HttpDelete
  global static void deleteCase() {
    RestRequest request = RestContext.request;
    String CaseId = request.requestURI.substring(
      request.requestURI.lastIndexOf('/') + 1
    );
    Case thisCase = [SELECT Id FROM Case WHERE Id = :CaseId];
    delete thisCase;
  }
  @HttpPut
  global static Id UpsertCase(String subject, String status, String origin, String priority, String id){
    Case thisCase = new Case(Id = id, Subject=subject, Status=status, Origin=origin, Priority=priority);
    // Match case by Id, if present.
        // Otherwise, create new case.
        upsert thisCase;
        // Return the case ID.
        return thisCase.Id;
  }
  @HttpPatch
  global static ID updateCasefields(){
    RestRequest request = RestContext.request;
        String caseId = request.requestURI.substring(
            request.requestURI.lastIndexOf('/')+1);
        Case thisCase = [SELECT Id FROM Case WHERE Id = :caseId];
        // Deserialize the JSON string into name-value pairs
        Map<String, Object> params = (Map<String, Object>)JSON.deserializeUntyped(request.requestbody.tostring());
        // Iterate through each parameter field and value
        for(String fieldName : params.keySet()) {
            // Set the field and value on the Case sObject
            thisCase.put(fieldName, params.get(fieldName));
        }
        update thisCase;
        return thisCase.Id;
  }
}