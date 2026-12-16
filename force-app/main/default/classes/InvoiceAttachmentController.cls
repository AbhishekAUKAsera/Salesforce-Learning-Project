public class InvoiceAttachmentController {
    Public Invoice_Custom__c invoice{get;set;}
    Public string bodyStr;
   

    public InvoiceAttachmentController() {
        invoice  = new Invoice_Custom__c();
        invoice = [Select id, Name, Account__c, invoice_Date__c from Invoice_Custom__c where id=: apexPages.currentPage().getParameters().get('Id')];
        GenerateInvoice(invoice);
    }
    
    Public static void GenerateInvoice( Invoice_Custom__c invoiceData){
        Attachment att=new Attachment();
 		att.Body=Blob.valueOf(invoiceData.Name  + invoiceData.Account__c + invoiceData.Id + invoiceData.invoice_Date__c);
 		att.Name='Note_' + System.now().format('yyyy_MM_dd_hh_mm_ss') + '.txt';
 		att.parentId=invoiceData.id;
 		insert att;
        
    }
    
   
}