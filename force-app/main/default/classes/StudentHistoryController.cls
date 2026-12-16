public with sharing class StudentHistoryController 
{
    @AuraEnabled(cacheable=true)  
   Public static List<Student_History__c> getStudentHistory()
   {
       return [Select id, Name, New_Value__c, Old_Value__c, Student__c, Record_Id__c from Student_History__c];
   }

   @AuraEnabled(cacheable=true)
   Public static List<Student_History__c> FindStudentHistory(String searchKey)
   {
        String Key = '%' + searchKey + '%';
        System.debug('Key ' + key);
        List<Student_History__c> lstStudHistory = [Select id, Name, New_Value__c, Old_Value__c, Student__c, Student__r.name, Record_Id__c from Student_History__c where Student__r.name Like : Key];
        System.debug('lstStudHistory ' + lstStudHistory);
        return lstStudHistory;
   }

   @AuraEnabled(cacheable=true)
   Public static List<Student_History__c> FindStudentHistoryCorrespondToStudent(String StudentId)
   {
        return [Select id, Name, New_Value__c, Old_Value__c, Student__c, Record_Id__c from Student_History__c 
                where Student__c =: StudentId];
   }

}