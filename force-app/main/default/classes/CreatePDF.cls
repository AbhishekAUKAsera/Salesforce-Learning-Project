/**
 * @description Generates a demo PDF from a small HTML template using Blob.toPdf() and
 *              stores it as a ContentVersion, attaching it to the given record via
 *              FirstPublishLocationId. Runs with sharing so record access is respected.
 * @author Abhishek Kasera
 * @last modified on  : 11-28-2026
 **/
public with sharing class CreatePDF {

    /**
     * @description Builds the HTML content, converts it to a PDF Blob, wraps it in a
     *              ContentVersion and inserts that file into Salesforce.
     * @return None. The generated Blob is persisted as a ContentVersion record; the newly
     *         created ContentVersion Id is not returned to the caller.
     * @throws DmlException if the running user cannot create ContentVersion records, or if
     *         the insert itself fails (for example, when the hardcoded FirstPublishLocationId
     *         does not exist in the target org or the running user lacks access to it).
     * @example
     * CreatePDF.getPDF();
     **/
    public static void getPDF(){

        String htmlContent = '<html><body><h1>Hello, PDF!</h1><p>This PDF was Generated with Blob.ToPdf() in Spring 26.</p></body></html>';

        Blob pdfblob = Blob.toPdf(htmlContent);

        ContentVersion cv = new ContentVersion();
        cv.Title = 'DemoPDF.pdf';
        cv.PathonClient = 'DemoPDF.pdf';
        cv.versionData = pdfblob;
        cv.isMajorVersion = true;
        cv.FirstPublishLocationId = '001g700000d7ERDAA2';

        // Enforce CRUD permission / user mode before the DML operation.
        if (!ContentVersion.SObjectType.getDescribe().isCreateable()) {
            throw new DmlException('Insufficient permissions to create ContentVersion records.');
        }
        Database.insert(cv, AccessLevel.USER_MODE);
    }
}