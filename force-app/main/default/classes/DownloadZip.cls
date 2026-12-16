public class DownloadZip {
    
    @AuraEnabled
    Public static List<Id> getFiles(String recordId){
        Set<Id> contentDocsIds = new Set<Id>();
        List<Id> ContentVersionIds = new List<Id>();
        for(ContentDocumentLink cdl : [Select ContentDocumentId from ContentDocumentLink where LinkedEntityId =: recordId]){
            contentDocsIds.add(cdl.ContentDocumentId);
        }
        system.debug('contentDocsIds ' + contentDocsIds);
        if(contentDocsIds.size() > 0){
            for(ContentVersion cv : [Select id from ContentVersion where ContentDocumentId in : contentDocsIds AND isLatest=true]){
                ContentVersionIds.add(cv.id);
            }
            return ContentVersionIds;
        }
        else{
            return null;
        }
    }
}