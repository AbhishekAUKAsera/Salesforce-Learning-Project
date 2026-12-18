@RestResource(urlMapping = '/TestAccountService/*')
Global class TestAccountService {
    /*
     * this name, industry, employees, revenue are same as mentioned in accountparser class
        {   
   			"name" : " JAsprit Bumrah",
            "industry" : "Agriculture",
            "employees" : 70,
            "revenue"  : 90.00
		}

        Agenda Behind Writing This Logic
This class was written to demonstrate/teach Salesforce REST API integration patterns, specifically:

JSON deserialization - How to parse incoming JSON request bodies into Apex objects
Input validation - Ensuring required fields are present before processing
SObject creation & DML - Creating and inserting Salesforce records from API data
REST response formatting - Returning structured JSON responses back to the caller
Mapping between API payload and Salesforce fields - Showing how to translate external data structure to internal Salesforce schema
Error handling - Returning appropriate HTTP status codes and error messages
     */
	@HttpPost
    global static void submitAccountDetails(){
        //Parse the JSON request into an AccountParser object
        /*
        Core parsing: Takes the raw JSON body, deserializes it into an AccountParser object (a DTO class with fields: name, industry, employees, revenue)
        */
        AccountParser accountDetails = (AccountParser) JSON.deserialize(RestContext.request.requestBody.toString(), AccountParser.class);
        
        //validate the request data
        if(accountDetails.name == null || accountDetails.industry == null){
            RestContext.response.statuscode = 400;
            RestContext.response.responseBody = Blob.valueOf('Name and industry are required fields');
            return;
        }
        //Create a new Account record in salesforce
        Account accobj = new Account();
        accobj.Name = accountDetails.Name;
        accobj.NumberofEmployees = accountDetails.employees;
        accobj.AnnualRevenue = accountDetails.revenue;
        accobj.Industry = accountDetails.Industry; 
        insert accobj;
        
        //Setting the Response back to caller
        AccountResponseWrapper resp = new AccountResponseWrapper();
        resp.AccountId = accobj.Id;
        resp.AccountName = accobj.Name;
        resp.NumberofEmployees = accobj.NumberOfEmployees;
        Restresponse res = RestContext.response;
        res.statuscode = 200;
        String returnstring = JSON.serialize(res);
        res.responseBody = Blob.valueOf(returnString);
        System.debug('res ' + res);
    }
}