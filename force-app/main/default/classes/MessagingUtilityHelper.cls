public class MessagingUtilityHelper 
{
    public static void SendBatchJobStatusNotifications(AsyncApexJob jobinfo, string jobName)
    {
        if(jobinfo != null)
        {
            Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();
  			//jobinfo.CreatedBy.Email that means myself only..          
            String [] toAddress = new String[]{jobinfo.CreatedBy.Email, 'abhishek.a.kasera@accenture.com', 'ishukrs75@gmail.com'};
            email.SetToAddresses(toAddress);
            
            email.SetReplyTo('customersupport@dell.com');
            
            email.SetSenderDisplayName('DELL WEEKLY BATCH JOB Support Team');
            
            String emailsubject = 'Alert: Hiring Manager Weekly Batch job status Notification: ' + jobName + ' - (' + jobinfo.Id + ')';
            email.SetSubject(emailsubject);
            
            string emailcontent = 'Dear Customer Support, <br/><br/> We are pleased to inform you that we have executed the Weekly Hiring Manager Update Batch Job. <br/><br/>'+
            					  	'Please find below the Batch job Status Details...: <br/><br/>'+
                                  	'Batch job Id ......: ' + jobinfo.Id+
	                                '<br/>Batch Job Name .....: '+ jobName +
                                    '<br/> Batch Job Status ....: ' + jobinfo.Status+
                                    '<br/> Total Number of Batches .....: ' + jobinfo.TotalJobItems+
                                    '<br/> Number of Batches Processed ....: ' + jobinfo.JobItemsProcessed+
                                    '<br/> Number of Batches Failed....: ' + jobinfo.NumberOfErrors +
                                    '<br/><br/> Please find the below address if any queries. '+
                                    '<br/><br/>  <i>*** This is a system Generated Email. Please Do Not Reply..</i>' +
                                    '<br/><br/> Thanks & Regards, <br/> Customer Support Team, <br/> Dell Inc. ';
            
            email.SetHtmlBody(emailcontent);
 
 //To send the email notification..
        Messaging.sendEmailResult[] results = Messaging.sendEmail(new Messaging.SingleEmailMessage[]{email});                            
                
        }
    }
    
    public static void SendTotalRevenueJobStatusNotifications(AsyncApexJob jobinfo, string jobName, Decimal revenueAmount)
    {  // string jobName = Batch Name 
        if(jobinfo != null)
        {
            Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();
  //jobinfo.CreatedBy.Email that means myself only..          
            String [] toAddress = new String[]{jobinfo.CreatedBy.Email, 'abhishek6966@gmail.com','ishukrs75@gmail.com'};
            email.setToAddresses(toAddress);
            
            email.setReplyTo('sunilkasera739@gmail.com');
            
            email.setSenderDisplayName('DELL WEEKLY BATCH JOB Support Team');
            
            String emailsubject = 'Alert: Customers Total Annual Revenue Batch job status Notification: ' + jobName + ' - ('+ jobinfo.Id+ ')';
            email.setSubject(emailsubject);
            
            string emailcontent = 'Dear Customer Support, <br/><br/> We are pleased to inform you that we have executed the Customers Total Annual Revenue Calculation Batch Job. <br/><br/>'+
            					  	'Please find below the Batch job Status Details...: <br/><br/>'+
                                  	'Batch job Id ......: ' + jobinfo.Id+
	                                '<br/>Batch Job Name .....: '+ jobName +
                                    '<br/> Batch Job Status ....: ' + jobinfo.Status+
                                    '<br/> Total Number of Batches .....: ' + jobinfo.TotalJobItems+
                                    '<br/> Number of Batches Processed ....: ' + jobinfo.JobItemsProcessed+
                                    '<br/> Number of Batches Failed....: ' + jobinfo.NumberOfErrors +
                					'<br/> Total Annual Revenue is....: ' + revenueAmount +
                                    '<br/><br/> Please find the below address if any queries. '+
                                    '<br/><br/>  <i>*** This is a system Generated Email. Please Do Not Reply..</i>' +
                                    '<br/><br/> Thanks & Regards, <br/> Customer Support Team, <br/> Dell Inc. ';
            
            email.setHtmlBody(emailcontent);
            
        Messaging.sendEmailResult[] results = Messaging.sendEmail(new Messaging.SingleEmailMessage[]{email});                       
                
        }
    }


}