public class InstitutesMentorSelectListController 
{
    Public String SelectedInstituteId{get;set;}
    Public String MentorId{get;set;}
    Public List<SelectOption> lstOptions{get;set;}
    Public List<Institute__C> InstitutesList{get;set;}
    Public List<Mentor__c> MentorsList{get;set;}
    Public List<Student__c> StudentsList{get;set;}
    Public List<Institute__c> lstInstituteMentors{get;set;}
    Public List<Mentor__c> lstMentorsStudents{get;set;}    
    
    Public Boolean hasCorrespondingStudent{get;set;}

    Public InstitutesMentorSelectListController()
    {
        lstOptions = new List<SelectOption>();
        lstOptions.add(new SelectOption('', 'Select Institute'));
        for(Institute__c inst : [Select id, name from Institute__c order by name])
        {
          lstOptions.add(new SelectOption(inst.id, inst.name));
        }
    }
    
    Public void GetRelatedMentors()
    {
      lstMentorsStudents = new List<Mentor__c>();
      if(SelectedInstituteId != null && SelectedInstituteId != '')
      {
         InstitutesList = [Select id, Name From Institute__c where id =: SelectedInstituteId];
         MentorsList = [Select id, Name, Institute__c from Mentor__c];
         lstInstituteMentors = [Select id, Name,(Select id, Name from Mentors__r) from Institute__C where id =: SelectedInstituteId];
         lstMentorsStudents = [Select id, Name, Institute__c,(Select id, Name, Class__c, City__c, State__c from Students__r) from Mentor__c 
                               where Institute__c =: SelectedInstituteId]; 
         for(Institute__c inst:lstInstituteMentors){           
               MentorsList.add(inst.Mentors__r);   
        }     
      }
      
    }
    Public void GetRelatedStudents()
    {
      StudentsList = [Select id, Name, City__c, Institute__c, Mentor__c from Student__c where Mentor__C =: MentorId];
    }
}