public with sharing class FileUploadController {
    /*
        Create a simple, @AuraEnabled Apex method that:
        Decodes the Base64 file data from the client
        Inserts a ContentVersion
        Finds the resulting ContentDocumentId
        Links it to the parent record via ContentDocumentLink
    */
    @AuraEnabled
    public static Id uploadFile(Id parentId, string base64Data, string fileName){
        String base64Content = base64Data.substringAfter('base64,');
        ContentVersion cv = new ContentVersion(Title = fileName, pathonClient=fileName, VersionData=EncodingUtil.base64Decode(base64Content));
        insert cv;

        Id docId = [SELECT ContentDocumentId FROM ContentVersion WHERE Id=:cv.Id].contentDocumentId;

        insert new ContentDocumentLink(ContentDocumentId = docId, LinkedEntityId=parentId, ShareType = 'V');

        return cv.Id;
    }
}
