global class ConvertAttachmenttoFile_Batch implements Database.Batchable<sobject>{

    public Database.QueryLocator start(Database.BatchableContext bc){
        //Collecting the attachment from the Notes and attachments.
        Return Database.getQueryLocator('SELECT Name, Body, ParentId FROM Attachment');
    }
    public void execute(Database.BatchableContext bc, List<Attachment> attList){
        //Create contentVersion for Each Attachment
        List<ContentVersion> cvList = new List<ContentVersion>();
        Map<id, attachment> attMap = new Map<Id, attachment>();
        for(Attachment att : attList){
            ContentVersion cv = new ContentVersion();
            cv.Title = att.Name;
            cv.PathOnClient = att.Name;
            cv.versionData = att.Body;
            cvList.add(cv);

            attMap.put(att.id, att);
        }
        insert cvList;

        Map<Id, Id> atCvIdMap = new Map<Id, Id>();
        for(integer i = 0; i < cvList.size(); i++){
            atCvIdMap.put(cvList[i].id, attList[i].id);
        }
        //Retrive ContentDocumentId => it is generated Automatically.
        Map<Id,ContentVersion> cvMap = new Map<Id,ContentVersion>([SELECT ContentDocumentId FROM ContentVersion 
                                                                   WHERE Id = :cvList]);

        //Create ContentDocumentLink for each ContentVersion
        List<ContentDocumentLink> cdLinkList = new List<ContentDocumentLink>();
        for(ContentVersion cv : cvMap.values()){
        	ContentDocumentLink cdLink = new ContentDocumentLink();
            cdLink.ContentDocumentId = cv.ContentDocumentId;
            //Link the attachment ParentId to LinkedEntityId
            cdLink.LinkedEntityId = attMap.get(atCvIdMap.get(cv.id)).ParentId;
            cdLink.ShareType = 'I';
            cdLinkList.add(cdLink);
        }
        insert cdLinkList;
        
        //Delete legacy attachment records
        //once the attachment are converted to files then we are Deleting the attachments.
        delete attList;

    }
    public void finish(Database.BatchableContext bc){
        System.debug('Batch Job Processing Completed');
    }
}