public with sharing class LWCExampleController {
    @Auraenabled(Cacheable=true)
    public static List<ContentVersion> retrieveFiles(){
        return [SELECT Id, Title, FileExtension, ContentDocumentId From ContentVersion];
    }
}