public class DynamiTriggerHandler 
{
    Public static void fetchTriggerdata(List<student__c> studentList)
    {
        String ObjectName;
        List<String> SelectedCheckboxElement;
        
        List<AT_Validations__c> AtValidationList = [Select id, Object_Name__c, RequiredFields__c from AT_Validations__c where Object_Name__c = 'Student__c'];
        ObjectName = AtValidationList[0].Object_Name__c;
        System.debug(ObjectName);
        System.debug(AtValidationList[0].RequiredFields__c);
        if(!AtValidationList.isEmpty())
        {
            for(AT_Validations__c at : AtValidationList)
            {
                SelectedCheckboxElement = at.RequiredFields__c.split(',');
            }
		System.debug(SelectedCheckboxElement);            
        }
        for(Student__c st : studentList)
        {
            System.debug('Student..: ' + st);
            for(String str : SelectedCheckboxElement)
            {
                System.debug('str..: ' + str);
               if(st.get(str) == null || st.get(str) == '')
               {
                    System.debug('str..: ' + str);
                   st.addError('Please Provide the Field Value from Dynamic Trigger Handler..');
               }
            }
        }
        
    }

}