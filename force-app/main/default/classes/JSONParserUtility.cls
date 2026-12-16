public class JSONParserUtility {
    public static void ParseJSONContent(){
        string productJSON = '{"productCode" : 40056, "productName" : "Laptop", "Manufacturer" : "Lenovo Inc.", "UnitPrice" : 42000, "Location" : "Korea"}';
        
        System.JSONParser prodParser = System.JSON.createParser(productJSON);
        
        while(prodParser.nextToken() != null){
            if(prodParser.getCurrentToken() == JSONToken.FIELD_NAME && prodParser.getText() == 'productCode'){
                prodParser.nextToken();
                System.debug('Product Code is  ' + prodParser.getIntegerValue());
            }
            if(prodParser.getCurrentToken() == JSONToken.FIELD_NAME && prodParser.getText() == 'productName'){
                prodParser.nextToken();
                System.debug('Product Name is ' + prodParser.getText());
            }
            if(prodParser.getCurrentToken() == JSONToken.FIELD_NAME && prodParser.getText() == 'Manufacturer'){
                prodParser.nextToken();
                System.debug('Manufacturer Name is  ' + prodParser.getText());
            }
            if(prodParser.getCurrentToken() == JSONToken.FIELD_NAME && prodParser.getText() == 'UnitPrice'){
                prodParser.nextToken();
                System.debug('Unit Price Value is ' + prodParser.getDecimalValue());
            }
            if(prodParser.getCurrentToken() == JSONToken.FIELD_NAME && prodParser.getText() == 'Location'){
                prodParser.nextToken();
                System.debug('Location value is ' + prodParser.getText());
            }
        }
        
    }
    
    public static void ParseAccountJSON(){
        String accountJSON = '{"Name" : "Raghav Juyal", "Rating" : "Hot", "Industry" : "Banking", "Type" : "Prospect", "Ownership" : "Public", "AnnualRevenue" : 420000.00, "Phone" : "9667300021", "Fax" : "99490014448", "Active__c" : "Yes", "Website" : "Salesforce.com", "CustomerPriority__c" : "High"}';
        System.JSONParser aParser = System.JSON.createParser(accountJSON);
        Account accRecord = new Account();
        /*while(aParser.nextToken() != null){
            if(aParser.getCurrentToken() == JSONtoken.FIELD_NAME && aParser.getText() == 'Name'){
                aParser.nextToken();
                accRecord.Name = aParser.getText();
            }
            if(aParser.getCurrentToken() == JSONtoken.FIELD_NAME && aParser.getText() == 'Rating'){
                aParser.nextToken();
                accRecord.Rating = aParser.getText();
            }
            if(aParser.getCurrentToken() == JSONtoken.FIELD_NAME && aParser.getText() == 'Industry'){
                aParser.nextToken();
                accRecord.Industry = aParser.getText();
            }
            if(aParser.getCurrentToken() == JSONtoken.FIELD_NAME && aParser.getText() == 'Type'){
                aParser.nextToken();
                accRecord.Type = aParser.getText();
            }
            if(aParser.getCurrentToken() == JSONtoken.FIELD_NAME && aParser.getText() == 'Ownership'){
                aParser.nextToken();
                accRecord.Ownership = aParser.getText();
            }
            if(aParser.getCurrentToken() == JSONtoken.FIELD_NAME && aParser.getText() == 'AnnualRevenue'){
                aParser.nextToken();
                accRecord.AnnualRevenue = aParser.getDecimalValue();
            }
            if(aParser.getCurrentToken() == JSONtoken.FIELD_NAME && aParser.getText() == 'Phone'){
                aParser.nextToken();
                accRecord.Phone = aParser.getText();
            }
            if(aParser.getCurrentToken() == JSONtoken.FIELD_NAME && aParser.getText() == 'Fax'){
                aParser.nextToken();
                accRecord.Fax = aParser.getText();
            }
            if(aParser.getCurrentToken() == JSONtoken.FIELD_NAME && aParser.getText() == 'Active__c'){
                aParser.nextToken();
                accRecord.Active__c = aParser.getText();
            }
            if(aParser.getCurrentToken() == JSONtoken.FIELD_NAME && aParser.getText() == 'Website'){
                aParser.nextToken();
                accRecord.Website = aParser.getText();
            }
            if(aParser.getCurrentToken() == JSONtoken.FIELD_NAME && aParser.getText() == 'CustomerPriority__c'){
                aParser.nextToken();
                accRecord.CustomerPriority__c = aParser.getText();
            }
        }
        insert accRecord;
        if(accRecord.Id != null){
            System.debug('Account Record Created With Id.. ' + accRecord.Id);
        }*/
        
        //SHORTCUT MECHANISM TO DESERIALIZE
        Account acc = (Account)System.JSON.deserialize(accountJSON, Account.class);
        insert acc;
        if(acc.Id != null){
            System.debug('Account Record Created With Id.. ' + acc.Id);
        }
    }
    
    Public static void ParserBulkOpportunitiesJSON()
    {
        string opportunityJSON = '[{"Name":"JSONOpportunity1","Amount":30000,"StageName":"Prospecting","LeadSource":"Web","CloseDate":"2020-01-20"},{"Name":"JSONOpportunity2","Amount":40000,"StageName":"Prospecting","LeadSource":"Web","CloseDate":"2020-02-24"},{"Name":"JSONOpportunity3","Amount":50000,"StageName":"Prospecting","LeadSource":"Web","CloseDate":"2020-04-10"}]';  
        
        System.JSONParser opParser = System.JSON.createParser(opportunityJSON);
         /*
        while(opParser.nextToken() != null){
            if(opParser.getCurrentToken() == JSONToken.START_ARRAY){
                opParser.nextToken();
                if(opParser.nextToken() == JSONToken.START_OBJECT){
                    while(opParser.nextToken() != null){
                        Opportunity opty = (Opportunity)System.JSON.deserialize(opportunityJSON, Opportunity.Class);
                        System.debug('Opportunity record is ' + opty);
                    }
                }
            }
        }
          */ 
        List<Opportunity> lstOpportunities = (List<Opportunity>) System.JSON.deserialize(opportunityJSON, List<Opportunity>.Class);
        
        insert lstOpportunities;
         
    }
    
    public static void ParsePostalDetailsJSON(){
        String branchDetailsJSON = '[{"Name":"Aluru","Description":null,"BranchType":"Branch Post Office","DeliveryStatus":"Delivery","Circle":"Andhra Pradesh","District":"Guntur","Division":"Tenali","Region":"Vijayawada","Block":"Ponnuru","State":"Andhra Pradesh","Country":"India","Pincode":"522124"},{"Name":"Chinalingayapalem","Description":null,"BranchType":"Branch Post Office","DeliveryStatus":"Delivery","Circle":"Andhra Pradesh","District":"Guntur","Division":"Tenali","Region":"Vijayawada","Block":"Ponnur","State":"Andhra Pradesh","Country":"India","Pincode":"522124"},{"Name":"Chintalapudi","Description":null,"BranchType":"Branch Post Office","DeliveryStatus":"Delivery","Circle":"Andhra Pradesh","District":"Guntur","Division":"Tenali","Region":"Vijayawada","Block":"Ponnur","State":"Andhra Pradesh","Country":"India","Pincode":"522124"},{"Name":"Kasukarru","Description":null,"BranchType":"Branch Post Office","DeliveryStatus":"Delivery","Circle":"Andhra Pradesh","District":"Guntur","Division":"Tenali","Region":"Vijayawada","Block":"Ponnuru","State":"Andhra Pradesh","Country":"India","Pincode":"522124"},{"Name":"Kondabalavaripalem","Description":null,"BranchType":"Branch Post Office","DeliveryStatus":"Delivery","Circle":"Andhra Pradesh","District":"Guntur","Division":"Tenali","Region":"Vijayawada","Block":"Ponnur","State":"Andhra Pradesh","Country":"India","Pincode":"522124"},{"Name":"Nidubrole","Description":null,"BranchType":"Sub Post Office","DeliveryStatus":"Non-Delivery","Circle":"Andhra Pradesh","District":"Guntur","Division":"Tenali","Region":"Vijayawada","Block":"Ponnur","State":"Andhra Pradesh","Country":"India","Pincode":"522124"},{"Name":"Nidubrolu Old Town","Description":null,"BranchType":"Branch Post Office","DeliveryStatus":"Delivery","Circle":"Andhra Pradesh","District":"Guntur","Division":"Tenali","Region":"Vijayawada","Block":"Ponnur","State":"Andhra Pradesh","Country":"India","Pincode":"522124"},{"Name":"Pandrapadu","Description":null,"BranchType":"Branch Post Office","DeliveryStatus":"Delivery","Circle":"Andhra Pradesh","District":"Guntur","Division":"Tenali","Region":"Vijayawada","Block":"Ponnur","State":"Andhra Pradesh","Country":"India","Pincode":"522124"},{"Name":"Ponnur","Description":null,"BranchType":"Sub Post Office","DeliveryStatus":"Delivery","Circle":"Andhra Pradesh","District":"Guntur","Division":"Tenali","Region":"Vijayawada","Block":"Ponnur","State":"Andhra Pradesh","Country":"India","Pincode":"522124"},{"Name":"Ponnur Bazar","Description":null,"BranchType":"Sub Post Office","DeliveryStatus":"Non-Delivery","Circle":"Andhra Pradesh","District":"Guntur","Division":"Tenali","Region":"Vijayawada","Block":"Ponnur","State":"Andhra Pradesh","Country":"India","Pincode":"522124"},{"Name":"Tallapalem","Description":null,"BranchType":"Branch Post Office","DeliveryStatus":"Delivery","Circle":"Andhra Pradesh","District":"Guntur","Division":"Tenali","Region":"Vijayawada","Block":"Ponnur","State":"Andhra Pradesh","Country":"India","Pincode":"522124"},{"Name":"Vaddemukkala","Description":null,"BranchType":"Branch Post Office","DeliveryStatus":"Delivery","Circle":"Andhra Pradesh","District":"Guntur","Division":"Tenali","Region":"Vijayawada","Block":"Ponnur","State":"Andhra Pradesh","Country":"India","Pincode":"522124"},{"Name":"Vallabharaopalem","Description":null,"BranchType":"Branch Post Office","DeliveryStatus":"Delivery","Circle":"Andhra Pradesh","District":"Guntur","Division":"Tenali","Region":"Vijayawada","Block":"Ponnur","State":"Andhra Pradesh","Country":"India","Pincode":"522124"},{"Name":"Valluru","Description":null,"BranchType":"Branch Post Office","DeliveryStatus":"Delivery","Circle":"Andhra Pradesh","District":"Guntur","Division":"Tenali","Region":"Vijayawada","Block":"Ponnur","State":"Andhra Pradesh","Country":"India","Pincode":"522124"},{"Name":"Vupparapalem","Description":null,"BranchType":"Branch Post Office","DeliveryStatus":"Delivery","Circle":"Andhra Pradesh","District":"Guntur","Division":"Tenali","Region":"Vijayawada","Block":"Ponnur","State":"Andhra Pradesh","Country":"India","Pincode":"522124"}]';
        
        List<PostalBranchDetails> lstBranchResults = (List<PostalBranchDetails>)System.JSON.deserialize(branchDetailsJSON, List<PostalBranchDetails>.class);
        System.debug('Branch Details are  ' + lstBranchResults);
    }

}