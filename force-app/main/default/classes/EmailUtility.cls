public class EmailUtility {
    
    public static void sendEmail(){
        // To Address
        // Body (Content)
        // Subject
        // CC Address
        // BCC Address
        // Attachments (Files)
        // Messaging
        /* Step1 - Create the object of SingleEmailMessage */
        
        List<Messaging.SingleEmailMessage> emailMessages = new List<Messaging.SingleEmailMessage>();
        
        Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();
        email.setSubject('My First Email From Salesforce');
        // Images/Buttons/Links/Bold/Color - HTML Body
        // Simple Text - Plain Text Body
        //email.plaintextbody = '';
        //email.toaddresses = '';
        List<String> toAddressList = new List<String>();
        toAddressList.add('abhishek6966@gmail.com');
        toAddressList.add('ishukrs75@gmail.com');
        
        List<String> bccAddressList = new List<String>();
        bccAddressList.add('sunilkasera739@gmail.com');
        
        email.setPlainTextBody('Hello Dear, My First Email From Salesforce!');
        email.setToAddresses(toAddressList);
        email.setBccAddresses(bccAddressList);
        
        emailMessages.add(email);
        
        List<Messaging.SendEmailResult> sendEmailResults = Messaging.sendEmail(emailMessages, false);
        
        for(Messaging.SendEmailResult sr: sendEmailResults){ // 10 Emails - 8 Success, 2 Fail
            Boolean isSuccess = sr.isSuccess(); // True OR False
            if(isSuccess){
                System.debug('Email Sent Successfully!!');
            }else{
                System.debug('Error while sending Email \n ');
                List<Messaging.SendEmailError> errors = sr.getErrors();
                System.debug(errors);
            }
        }
        //public Messaging.SendEmailResult[] sendEmail(Messaging.Email[] emails, Boolean allOrNothing)
    }
    
    /*public class Messaging{
public class SingleEmailMessage{

}
}*/
}