public with sharing class CursorController {
    @AuraEnabled
    public static CursorResultWrapper processCursor(CursorResultWrapper wrapper){
        try{
            Database.Cursor cursorLocator;
            if(wrapper.stringlocator == null){
                cursorlocator = Database.getCursor('SELECT Id, Name FROM Contact order by name ');
            }else{
                cursorlocator = (Database.Cursor)JSON.deserializeStrict(wrapper.stringlocator, Database.Cursor.class);
            }
            wrapper.records = cursorLocator.fetch(wrapper.position, wrapper.batchSize);
            wrapper.stringlocator = JSON.serialize(cursorLocator);
            wrapper.position++;
            return wrapper;
        }catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }
    
    public class CursorResultWrapper{
        @auraEnabled
        public integer position{get;set;}
        @auraEnabled
        public integer BatchSize{get;set;}
        @auraEnabled
        public List<contact> records{get;set;}
        @auraEnabled
        public String stringlocator{get;set;}
    }

}