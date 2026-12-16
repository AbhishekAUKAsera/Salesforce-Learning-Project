public with sharing class generatePdf {
    @AuraEnabled
    public static Id generatePdfMethod(String idAccount){
        Blob strPdfBody = null;
        try{
            Account objAccount = [Select Name from Account where id =: idAccount Limit 1];
            PageReference objPagePdf = Page.pdfTemplate;
            objPagePdf.getParameters().put('Id', idAccount);
            strPdfBody =  objPagePdf.getContent();

            ContentVersion objVersion = new ContentVersion();
            objVersion.ContentLocation = 'S';
            objVersion.PathOnClient = 'Test ' +objAccount.Name +'.pdf';
            objVersion.Title = 'Test ' +objAccount.Name;
            objVersion.VersionData = strPdfBody;
            insert objVersion;

            Id objDocId = [SELECT ContentDocumentId FROM ContentVersion WHERE Id =:objVersion.Id].ContentDocumentId;
            ContentDocumentLink objDocumentLink = New ContentDocumentLink();
            objDocumentLink.LinkedEntityId = objAccount.Id;
            objDocumentLink.ContentDocumentId = objDocId;
            objDocumentLink.shareType = 'V';
            insert objDocumentLink;
            return objDocumentLink.Id;
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }
}