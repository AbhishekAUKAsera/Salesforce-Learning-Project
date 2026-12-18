public class AccountTriggerHandler 
{
    // Static variable to prevent recursive updates from the future method
    public static Boolean isFirstTime = true; 
    private boolean m_isExecuting = false;
    private integer BatchSize = 0;
    public static boolean isFromBatchJob;
    public static boolean isFromUploadAPI=false;
    
    
    /*
        public AccountTriggerHandler(boolean isExecuting, integer size){
            m_isExecuting = isExecuting;
            BatchSize = size;
        }
    */
    public void onBeforeInsert(List<Account> lstAccount){
        System.debug('Account Trigger on Before Insert');
    }
    public void onAfterInsert(List<Account> newAccount){
        System.debug('Account Trigger on After Insert');
        /*
            When the Account is Created,Create a Task Record under that Account and assign the Task to the Account Owner.
            Use the below information
            * Subject - Created from Apex Trigger
            * Description - Created from Apex Trigger
            * Due Date - Todays Date + 7
            * Status - Not Started
            * Priority - High
            * OwnerId - Account OwnerId
            * WhatId - Account.Id
        */
        /* Sub-Problems */
        //https://www.pantherschools.com/send-an-email-using-apex-trigger/
        // 1. Check if the code is running after insert
        // Do not make any DML withing for loop ( LIMIT - 150 ~ 151 )
        // Do not make any SOQL withing for loop ( LIMIT - 100 ~ 101 )
        
        List<Task> taskRecordToInsertList = new List<Task>();
        List<Messaging.SingleEmailMessage> emailMessages = new List<Messaging.SingleEmailMessage>();
        
        List<Account> newAccountList = [SELECT Id, Name, Phone, Industry, OwnerId, Owner.Name, Owner.Email FROM Account WHERE Id IN: newAccount];
        
        for(Account acc : newAccountList){ // Trigger.size = 200
            // Prepare Task Record
            if(acc.Phone != null && acc.Industry != null){ // 20
                
                // Requirement #1 - Create Task
                Task t = new Task();
                t.Subject = 'Created from Apex Trigger';
                t.Description = 'Created from Apex Trigger';
                t.Status = 'Not Started';
                t.Priority = 'High';
                t.ActivityDate = System.today().addDays(7);
                t.WhatId = acc.Id;
                t.OwnerId = acc.OwnerId;
                taskRecordToInsertList.add(t);
                
                // Requirement #2 - Send Email
                // Prepare Email - DRAFT Email
                Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();
                email.setSubject('New Account '+acc.Name+' has been assigned!');
                // OwnerId (User/Queue)
                String emailBody = 'Dear '+acc.Owner.Name+' <br/><br/>';
                emailBody += 'A new account <b>'+acc.Name+'</b> has been created in Salesforce. The account is missing some important information Phone & Industry.<br/><br/>';
                emailBody += 'Please try to collect this information and update the account ASAP.<br/><br/>';
                emailBody += '<b>Thanks & Regards,<br/>';
                emailBody += 'Panther Schools</b>';
                
                //email.setPlainTextBody(emailBody);
                email.setHtmlBody(emailBody);
                
                List<String> toAddress = new List<String>();
                //if we have Lead/Contact/User object then we can send email based on - user Email or user Id.
                toAddress.add(acc.OwnerId); // OwnerEmail
                email.setToAddresses(toAddress);
                
                List<String> bccAddress = new List<String>();
                bccAddress.add('abhishek6966@gmail.com');
                
                email.setBccAddresses(bccAddress);
                
                // Prepare the Attachment and send along with the email
                Messaging.EmailFileAttachment attach = new Messaging.EmailFileAttachment();
                //if you want pdf file just add attach.setFileName('Panther-Schools.pdf')
                attach.setFileName('Panther-Schools.txt'); // pdf, txt, png, jpg, jpeg, word, zip
                
                String strBody = 'This is simple text attached from Salesforce';
                Blob textBody = Blob.valueOf(strBody);
                attach.setBody(textBody);
                
                List<Messaging.EmailFileAttachment> fileAttachments = new List<Messaging.EmailFileAttachment>();
                fileAttachments.add(attach);
                
                email.setFileAttachments( fileAttachments );
                
                email.setReplyTo('no-reply@gmail.com');
                email.setSenderDisplayName('Amit From Panther Schools');
                // Add Email to the List
                emailMessages.add(email);
            }
        }
        // insert Task Record
        insert taskRecordToInsertList;
        // 200 times
        
        // Send Email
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
    }
    public void onAfterUpdate(List<Account> newAccount, List<Account> oldAccount, Map<Id, Account> newAccountMap, Map<Id, Account> oldAccountMap){
        System.debug('Account Trigger on After Update');
    }
    public void onBeforeUpdate(List<Account> newAccount, List<Account> oldAccount, Map<Id, Account> newAccountMap, Map<Id, Account> oldAccountMap){
        System.debug('Account Trigger on Before Update');
    }
    Public Static void handleBeforeDelete(List<Account> oldAccountList, Map<Id, Account> oldAccountMap){
        Set<Id> AccountIds = new Set<Id>();
        AccountIds = Trigger.oldMap.keySet();
        List<opportunity> opportunityList = [Select id, AccountId, Name, StageName from Opportunity where AccountId in : AccountIds 
                                             AND isWon = True];
        Map<Id, Opportunity> opportunitiesMap = new Map<Id, Opportunity>();
        //Key -> AccountId, Value-> Opportunity
        //Approach 1 Using List
        /*
            for(Account acc : Trigger.old)
            {
            for(opportunity opp : opportunityList)
            {
            if(acc.id == opp.AccountId)
            {
            acc.AddError('You cannot delete the Account which has closed won Opportunity. Please Contact Your Administrator.');
            }
            }
            }
        */
        for(Opportunity opp : opportunityList)
        {
            if(!opportunitiesMap.containsKey(opp.AccountId))
            {
                opportunitiesMap.put(opp.AccountId, opp);
            }
        }
        for(Account acc : oldAccountList)
        {
            if(opportunitiesMap.containskey(acc.id))
            {
                acc.AddError('You cannot delete the Account which has closed won Opportunity. Please Contact Your Administrator.');
            }
        }   
    }
    public static void saveFieldHistories(List<Account> newAccounts, Map<Id, Account> oldMap){
        FieldTrackerService fts = FieldTrackerService.getInstance('Account');
        fts.saveFieldHistories(newAccounts, oldMap);
    }
    public static void updateAccountNumberField(List<Account> newAccList){
        for(Account acc : newAccList){
            System.debug('Industry: ' + acc.Industry);
            System.debug('IsAvailable : ' + acc.IsAvailable__c);
            if(acc.Industry != null && acc.isAvailable__c == true){
                acc.AccountNumber = '6966';
            }
        }	
    }
    public static void createRelatedContacts(List<Account> accList){
        System.debug('Trigger Called After Insert');
        System.debug('newAccountList ' + accList);	
        
        List<contact> conList = new List<Contact>();
        
        For(Account acc : accList){
            Contact conObj = new Contact();
            conObj.AccountId = acc.Id;
            conObj.LastName = 'Peter Andrew';
            
            conList.add(conObj);
        }
        if(!conList.isEmpty()){
            insert conList;
        }
    }
    public static void updateAccountNumber(Map<Id, Account> OldAccountMap, List<Account> newaccList){
        System.debug('NEW ACCOUNT LIST ' + newaccList);
        System.debug('Old ACCOUNT MAP ' + OldAccountMap);
        for(Account acc : newaccList){
            if(OldAccountMap != null && acc.Industry != OldAccountMap.get(acc.Id).Industry &&
               acc.IsAvailable__c == true){
                   acc.AccountNumber = '1020';
               }else{
                   acc.AccountNumber = '3040';
               }
        }
    }
    public static void copyBillingToShipping(List<Account> accList){
        for(Account acc : accList){
            if(acc.Copying_Billing_to_Shipping__c){
                acc.ShippingCity = acc.BillingCity;
                acc.ShippingCountry = acc.BillingCountry;
                acc.ShippingPostalCode = acc.BillingPostalCode;
                acc.ShippingState = acc.BillingState;
                acc.ShippingStreet = acc.BillingStreet;
            }
        }
    }
    
    public static void handleBeforeInsert(List<Account> accountList){
        AccountTriggerHelper.UpdateAccountShippingAddress(accountList);
        AccountTriggerHelper.checkDuplicateAccount(accountList);
    }
    public static void handleBeforeUpdate(List<Account> accountList){
        for(Account acc : accountList){
            if(acc.ShippingStreet == null || acc.ShippingCity == null || acc.ShippingCountry == null || acc.ShippingPostalCode == null || acc.ShippingState == null){
                acc.ShippingStreet = acc.BillingStreet;
                acc.ShippingCity = acc.BillingCity;
                acc.ShippingCountry = acc.BillingCountry;
                acc.ShippingPostalCode = acc.BillingPostalCode;
                acc.ShippingState = acc.BillingState;   
            }
        }
        AccountTriggerHelper.checkDuplicateAccount(accountList);
    }
    public static void handleAfterInsert(List<Account> accountList){
        List<Task> tskList = new List<Task>();
        for(Account acc : accountList){
            Task t = new Task();
            t.Subject = 'Created from Account Trigger';
            t.Description = 'Created from Account Trigger';
            t.ActivityDate = System.today().addDays(7);
            t.Status = 'NOT Started';
            t.priority = 'High';
            t.WhatId = acc.Id;
            t.OwnerId = acc.OwnerId;
            
            tskList.add(t);
        }
        insert tskList;
    }
    public static void handleAfterUpdate(){
        
    }
    
    public static void handleAfterInsertUpdate(List<Account> newAccounts, Map<Id, Account> oldMap){
        Set<Id> accountIdsToValidate = new Set<Id>();
        for(Account acc : newAccounts){
            // If insert, or if update and address fields changed
            if(oldMap == null || (acc.BillingStreet != oldMap.get(acc.Id).BillingStreet || acc.BillingCity != oldMap.get(acc.Id).BillingCity ||
                                  acc.BillingState != oldMap.get(acc.Id).BillingState ||
                                  acc.BillingPostalCode != oldMap.get(acc.Id).BillingPostalCode ||
                                  acc.BillingCountry != oldMap.get(acc.Id).BillingCountry)){
                                      // Ensure the address fields are not entirely blank before calling out
                                      if(acc.BillingStreet != null || acc.BillingCity != null) {
                                          accountIdsToValidate.add(acc.Id);
                                      }
                                  }
        }
        // Call future method only if we have records to process and it's the first execution
        if (!accountIdsToValidate.isEmpty() && isFirstTime) {
            isFirstTime = false; // Block future trigger executions in this transaction
            ExternalSystemCallout.validateAddressesAsync(accountIdsToValidate);
        }
    }
    
}