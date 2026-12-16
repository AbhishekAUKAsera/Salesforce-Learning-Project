trigger StudentTriggerAgain on Student__c (before insert, before update) 
{
    if(Trigger.isBefore && (Trigger.isInsert || Trigger.isUpdate))
    {
        DynamiTriggerHandler.fetchTriggerdata(Trigger.New);
      /*  
        for(Student__c  st : Trigger.New)
        {
          if(st.Name=='' && st.Name == null ) 
          {
            st.name.addError('Please Enter the Value in Name Field.');
          }
          if(st.Mentor__c=='' && st.Mentor__c == null ) 
          {
            st.Mentor__c.addError('Please Enter the Value in Mentor Field.');
          }
          if(st.Institute__c=='' && st.Institute__c == null ) 
          {
            st.Institute__c.addError('Please Enter the Value in Institute Field.');
          }
          if(st.Class__c=='' && st.Class__c == null ) 
          {
            st.Class__c.addError('Please Enter the Value in Class Field.');
          }
          if(st.City__c=='' && st.City__c == null ) 
          {
            st.City__c.addError('Please Enter the Value in City Field.');
          }
          if(st.State__c=='' && st.State__c == null ) 
          {
            st.State__c.addError('Please Enter the Value in State Field.');
          }
       }
     */
    }

}