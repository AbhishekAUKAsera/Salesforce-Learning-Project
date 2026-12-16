public class NotesController 
{
    @AuraEnabled
    public static List<Note__c> fetchNotes()
    {
        return [Select Id, Name, Status__c, Title__c from Note__c];
    }

    @AuraEnabled
    public static Boolean completeTask(Id recordId)
    {
        List<Note__C> lstNotes = [Select Id, Status__c from Note__c where Id =: recordId];
        if(lstNotes!= null && !lstNotes.isEmpty())
        {
            for(Note__c note : lstNotes)
            {
                note.Status__c = 'Completed';
            } 
        }
        try {
            update lstNotes;
            return True;
        } 
        catch (DMLException ex) 
        {
            System.debug(ex.getMessage());
            return False;
        } 
    }
    @AuraEnabled
    public static Note__c createNoteRecord(String strTitle)
    {
        Note__c note = new Note__C();
         note.Title__c = strTitle;
         note.Status__c = 'To Do';
         insert note;
         return note;       
    }
    
}