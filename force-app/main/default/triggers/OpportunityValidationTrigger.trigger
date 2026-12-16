/**
 * OpportunityValidationTrigger
 *
 * This trigger is responsible for validating the Opportunity record data before insert or update.
 * The trigger checks for disallowed characters in the Opportunity's string and text area fields.
 * If a disallowed character is found, an error message is added to the Opportunity record.
 */
trigger OpportunityValidationTrigger on Opportunity(
  before insert,
  before update
) {
  //Set of disallowed characters to Validate against
  Set<String> disallowedCharacters = new Set<String>{
    '<',
    '>',
    '&',
    '\"',
    '\''
  };

  // Map of Opportunity fields and their descriptions
  Map<String, Schema.SObjectField> fieldMap = Schema.getGlobalDescribe()
    .get('Opportunity')
    .getDescribe()
    .fields.getMap();

  // Loop through all new Opportunity records
  //fieldMap {accountid=AccountId, amount=Amount, campaignid=CampaignId, city__c=City__c, closed_lost_reason__c=Closed_Lost_Reason__c, closedate=CloseDate, connectionreceivedid=ConnectionReceivedId, connectionsentid=ConnectionSentId, contactid=ContactId, createdbyid=CreatedById, ...}
  for (Opportunity opp : Trigger.new) {
    for (String fieldName : fieldMap.keySet()) {
      Schema.SObjectField field = fieldMap.get(fieldName);
      Schema.DescribeFieldResult fieldDesc = field.getDescribe();

      // Check if the field is a string or text area
      if (fieldDesc.getType() == Schema.DisplayType.String || fieldDesc.getType() == Schema.DisplayType.TextArea) {
      // Check if the field has a value
      if (opp.get(fieldName) != null) {
        // Loop through the disallowed characters
        for (String disallowedCharacter : disallowedCharacters) {
           // Check if the field value contains a disallowed character
           if (String.valueOf(opp.get(fieldName)).contains(disallowedCharacter)) {
              // Add error message to Opportunity record if a disallowed character is found
              opp.addError(disallowedCharacter+' is not allowed in input fields.');
              break;
           }
        }
     }
  }
}
}
}