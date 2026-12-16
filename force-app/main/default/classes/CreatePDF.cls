public class CreatePDF {

    public static void getPDF(){
        String htmlContent = '<html><body><h1>Hello, PDF!</h1><p>This PDF was Generated with Blob.toPdf() in spring 26</p></body></html>';
        Blob pdfBlob = blob.toPdf(htmlContent);//Creates a binary object out of the given string, encoding it as a PDF file.
        Contentversion cv = new ContentVersion();
        cv.Title = 'DemoPDF.pdf'; //Name of Pdf file
        cv.PathOnClient = 'Demopdf.pdf';
        cv.VersionData = pdfBlob; 
        cv.IsMajorVersion = true;
        cv.FirstPublishLocationId = 'a2JdM0000002VR7UAM';//This will hold the Id of the record on which this PDf file get tagged..
        insert cv;
    }
}