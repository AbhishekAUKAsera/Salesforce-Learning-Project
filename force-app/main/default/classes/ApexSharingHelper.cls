public without sharing class ApexSharingHelper {
    public void shareLoanRecordsWithParticipants(List<participant__c> lstparticipants){
        
        List<Loan__Share> lstLoanShareRecordsToInsert = new List<Loan__Share>();
        
        for(participant__c objparticipant : lstparticipants){
            Loan__share objShare = new Loan__share();
            objShare.AccessLevel = objparticipant.Access_Level__c;// Access level as defined on the Participant record
            objShare.ParentId = objparticipant.Loan__c; // The Loan Record Id to be Shared
            objShare.UserOrGroupId = objParticipant.User__c; //The user with whom the loan record is to be shared
            System.debug('Schema.Loan__Share.RowCause.Universal_Bank_Member__c ' + 
                        Schema.Loan__Share.RowCause.Universal_Bank_Member__c);
            objShare.RowCause = Schema.Loan__Share.RowCause.Universal_Bank_Member__c; //Apex Sharing Reason as the RowCause
            
            lstLoanShareRecordsToInsert.add(objShare);   
        }
        if(!lstLoanShareRecordsToInsert.isEmpty()){
            insert lstLoanShareRecordsToInsert;
        }
        
    }
}