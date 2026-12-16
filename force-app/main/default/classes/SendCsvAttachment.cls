public class SendCsvAttachment {
    
    public static map<String,String> SendMail()
    {
        map<String, String> result = new map<String, String> ();
        String csv = 'Id,Name\n';
        for ( List<Account> accts : [ SELECT id, name FROM Account LIMIT 10 ] ) 
        {
            for ( Account acct : accts )
            {
                csv += acct.id + ',' + acct.name.escapeCsv() + '\n';
                System.debug('CSV IN FOR LOOP ' + csv);
            }
        }
        result = SendCsvEmail(csv);
        return result;
    } 
    
    public static map<String,String> SendCsvEmail(String CsvData)
    {
        //System.debug('CsvData ' +CsvData); 
        map<String, String> result = new map<String, String> ();
        try{
            Messaging.EmailFileAttachment csvAttachment = new Messaging.EmailFileAttachment();
            Blob csvBlob = blob.valueOf(CsvData);
            String csvName = 'CsvFileName.csv';
            csvAttachment.setFileName(csvName);
            csvAttachment.setBody(csvBlob);
            Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();
            String[] toAddresses = new String[]{'abhishek6966@gmail.com', 'abhishek.kasera@ksolves.com'};
                String subject = 'Test CVS Email';
            email.setSubject(subject);
            email.setToAddresses(toAddresses);
            email.setPlainTextBody('Test CSV Email');
            email.setFileAttachments(new Messaging.EmailFileAttachment[]{csvAttachment});
            Messaging.SendEmailResult[] r = Messaging.sendEmail(new Messaging.SingleEmailMessage[]{email});
            if (r[0].success) {
                System.debug('The email was sent successfully.');
                result.put('SUCCESS', 'The email was sent successfully.');
            } else {
                System.debug('The email failed to send: ' + r[0].errors[0].message);
                result.put('ERROR', 'The email failed to send: ' + r[0].errors[0].message);
            }
        }
        catch(Exception EX)
        {
            System.debug('The email failed to send: ' + Ex.getMessage());
            result.put('ERROR', 'The email failed to send: ' + Ex.getMessage());
        }
        return result;
    }
    
}