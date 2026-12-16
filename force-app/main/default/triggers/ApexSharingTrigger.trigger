trigger ApexSharingTrigger on Participant__c (after insert) {
    new ApexSharingHelper().shareLoanRecordsWithParticipants(Trigger.New);
}