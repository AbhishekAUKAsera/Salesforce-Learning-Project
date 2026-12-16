trigger BackupdatastudentHistory on Student__c (After Update, After Insert) 
{
    List<Student_History__c> StudentHistoryList = new List<Student_History__c>();
    if(Trigger.isAfter && (Trigger.isInsert || Trigger.isUpdate))
    {
        For(Student__c st : Trigger.New)
        {
            SObjectType StudentType = Schema.getGlobalDescribe().get('student__c');
            Map<String,Schema.SObjectField> mfields = StudentType.getDescribe().fields.getMap();            
            List<String> studentFieldList = new List<String>();
            for(String s : mfields.keySet())
            {
                studentFieldList.add(mfields.get(s).getdescribe().getName());
            }
            for(String studfield : studentFieldList)
            {
                System.debug('studfield.. ' + studfield);
                
                    string oldnamevalue = (string)Trigger.oldMap.get(st.Id).get(studfield);
                    String newnamevalue = (String)Trigger.newMap.get(st.Id).get(studfield);
                    if(oldnamevalue != newnamevalue)
                    {
                        Student_History__c shc = new Student_History__c();
                        shc.Field_Name__c = studfield;
                        shc.New_Value__c = newnamevalue;
                        shc.Old_Value__c = oldnamevalue;
                        shc.Student__c = st.id;
                        
                        StudentHistoryList.add(shc);
                    }                
            }    
        }
        insert  StudentHistoryList; 
    }
}