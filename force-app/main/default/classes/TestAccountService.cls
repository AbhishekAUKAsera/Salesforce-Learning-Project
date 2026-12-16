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
     */
	@HttpPost
    global static void submitAccountDetails(){
        //Parse the JSON request into an AccountParser object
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