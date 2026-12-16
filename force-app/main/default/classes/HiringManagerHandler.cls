public class HiringManagerHandler {
    public static void AfterInsert(List<Hiring_Manager__c> lstHrs){
        List<Recruiter__c> lstRecruiters = new List<Recruiter__c>();
        if(!lstHrs.isEmpty()){
            for(Hiring_Manager__c hr : lstHrs){
                Recruiter__c rec = new Recruiter__c();
                rec.Name = hr.Name;
                rec.Email_Id__c = hr.Email_Id__c;
                rec.Contact_Number__c = hr.Contact_Number__c;
                rec.Location__c = hr.Location__c;
                
                rec.Hiring_Manager__c = hr.Id;
                
                lstRecruiters.add(rec);
            }
            if(!lstRecruiters.isEmpty()){
                insert lstRecruiters;
            }
        }
    }
    
    public static void AfterUpdate(Map<Id, Hiring_Manager__c> hrsToUpdate){
        List<Recruiter__c> RecruitersToUpdate = new List<Recruiter__c>();
        List<Recruiter__c> lstRecruiters = [SELECT Id, Name, Contact_Number__c, Email_Id__c, Hiring_Manager__c, 
                                            Location__c FROM Recruiter__c WHERE Hiring_Manager__c IN :
                                           hrsToUpdate.KeySet()];
        if(!lstRecruiters.isEmpty()){
            for(Recruiter__c rec : lstRecruiters){
                Hiring_Manager__c hr = hrsToUpdate.get(rec.Hiring_Manager__c);
                rec.Name = hr.Name;
                rec.Location__c = hr.Location__c;
                rec.Contact_Number__c = hr.Contact_Number__c;
                rec.Email_Id__c = hr.Email_Id__c;
                
                RecruitersToUpdate.add(rec);
            }
            if(!RecruitersToUpdate.isEmpty()){
                Update RecruitersToUpdate;
            }
        }
    }
}