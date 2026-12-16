/*
 * @ Author : Abhishek Kasera
 * @ Description : This Class Contains All the Business Logic to be used to Synchronize the Data from 
 * 				   Hiring Manager to Recruiter and Vice-Versa.
 * @ Version : 1.0
 * @ Created Date : Feb 15, 2026
 * @ References : SyncHiringManagerRecordsTrigger
 * @ Modified By : Abhishek Kasera
 * Modified By     Modified Date     Reason
 * -----------------------------------------
 * Abhishek        Feb 15, 2026      Due to Fix the Defect #23890
*/
public class SyncHiringManagerRecordsHandler {
    
    /*
     * @ Method Name : AfterInsert
     * @ Description : This Method Will Create the Recruiter Records based on the Hiring Manager Record Record Details.
     * @ Parameters : 
     *    @Param Name : lstHRRecords  @Type : List<Hiring_Manager__c>
     * @ Returns : N/A
     * @ Throws : N/A
     * @ References : SyncHiringManagerRecordsTrigger
     * @ Version : 1.0
     */
    
    public static void AfterInsert(List<Hiring_Manager__c> lstHRRecords){
        List<Recruiter__c> lstRecruiters = new List<Recruiter__c>();
        if(!lstHRRecords.isEmpty()){
            for(Hiring_Manager__C hr : lstHRRecords){
                //Create a RecruiterRecord
                Recruiter__c rec = new Recruiter__c();
                rec.Hiring_Manager__c = hr.Id;
                rec.Name = hr.Name;
                rec.Location__c = hr.Location__c;
                rec.Email_Id__c = hr.Email_Id__c;
                rec.Contact_Number__c = hr.Contact_Number__c;
                
                lstRecruiters.add(rec);
            }
        }
        if(!lstRecruiters.isEmpty()){
            insert lstRecruiters;
        }    
    }
    
    /*
     * @ Method Name : AfterUpdate
     * @ Description : This Method Will Synchronize the Related Recruiter Records based on the Latest 
     * 				   value of Hiring Manager Record Details.
     * @ Parameters : 
     *    @Param Name : mapHRRecords  @Type : Map<Id, Hiring_Manager__c>
     * @ Returns : N/A
     * @ Throws : N/A
     * @ References : SyncHiringManagerRecordsTrigger
     * @ Version : 1.0
     */
    public static void AfterUpdate(Map<Id, Hiring_Manager__c> mapHRRecords){
        List<Recruiter__c> recruitersToUpdate = new List<Recruiter__c>();
        List<Recruiter__c> lstRecruiters = [SELECT Id, Name, Contact_Number__c, Email_Id__c, Hiring_Manager__c, Location__c
                                            FROM Recruiter__c WHERE Hiring_Manager__c IN : mapHRRecords.keyset()];
        
        if(!lstRecruiters.isEmpty()){
            for(Recruiter__c rec : lstRecruiters){
                
                Hiring_Manager__c hr = mapHRRecords.get(rec.Hiring_Manager__c);
                
                rec.Hiring_Manager__c = hr.Id;
                rec.Name = hr.Name;
                rec.Location__c = hr.Location__c;
                rec.Email_Id__c = hr.Email_Id__c;
                rec.Contact_Number__c = hr.Contact_Number__c;
                
                recruitersToUpdate.add(rec);
            }
            if(!recruitersToUpdate.isEmpty()){
                Update recruitersToUpdate;
            }
        }
    }
}