public with sharing class ExternalSystemCallout {
    /* public static ExternalSystemResponse makeCallout(String requestData) {
HttpRequest req = new HttpRequest();
req.setEndPoint('https://api.externalsystem.com/service');
req.SetMethod('POST');
req.setHeader('content-type', 'application/json');
req.setBody(requestData);
req.setTimeout(120000);

Http http = new Http();
HttpResponse res;
try {
res = http.send(req);
if (res.getStatusCode() == 200) {
System.debug('Parsed Response is ' + parseResponse(res.getBody()));
return parseResponse(res.getBody());
} else {
throw new ExternalSystemException(
'Error from external system: ' +
res.getStatusCode() +
' ' +
res.getStatus()
);
}
} catch (Exception e) {
throw new ExternalSystemException('Callout error: ' + e.getMessage());
}
}

private static ExternalSystemResponse parseResponse(String responseBody) {
return (ExternalSystemResponse) JSON.deserialize(
responseBody,
ExternalSystemResponse.class
);
}

public class ExternalSystemException extends Exception {
}

public class ExternalSystemResponse {
public Boolean success;
public string Message;
public Map<String, object> data;
}*/
    
    @future(callout=true)
    public static void validateAddressesAsync(Set<Id> accountIds) {
        // 1. Query the accounts that need validation
        List<Account> accountsToProcess = [
            SELECT Id, BillingStreet, BillingCity, BillingState, BillingPostalCode, BillingCountry 
            FROM Account 
            WHERE Id IN :accountIds
        ];
        
        List<Account> accountsToUpdate = new List<Account>();

        // 2. Loop through accounts and make callouts
        for (Account acc : accountsToProcess) {
            String requestData = JSON.serialize(new Map<String, String>{
                'Street'     => acc.BillingStreet, 
                'city'       => acc.BillingCity, 
                'state'      => acc.BillingState,
                'postalCode' => acc.BillingPostalCode, 
                'country'    => acc.BillingCountry
            });

            try {
                ExternalSystemResponse response = makeCallout(requestData);
                
                if (response.success && response.data != null) {
                    // Create a new Account instance for the update to avoid querying issues
                    Account accToUpdate = new Account(Id = acc.Id);
                    Boolean needsUpdate = false;

                    if (response.data.containsKey('standardizedStreet')) {
                        accToUpdate.BillingStreet = (String)response.data.get('standardizedStreet');
                        needsUpdate = true;
                    }
                    if (response.data.containsKey('standardizedCity')) {
                        accToUpdate.BillingCity = (String)response.data.get('standardizedCity');
                        needsUpdate = true;
                    }
                    // Add other fields as necessary...

                    if (needsUpdate) {
                        accountsToUpdate.add(accToUpdate);
                    }
                } else {
                    System.debug('Address validation failed for Account ' + acc.Id + ': ' + response.Message);
                    // Note: You cannot use .addError() in a future method. 
                    // Consider logging this to a custom error log object.
                }
            } catch (Exception e) {
                System.debug('Exception during callout for Account ' + acc.Id + ': ' + e.getMessage());
            }
        }

        // 3. Bulk DML Update
        if (!accountsToUpdate.isEmpty()) {
            // By-pass the recursion check for this specific update
            AccountTriggerHandler.isFirstTime = false; 
            update accountsToUpdate;
        }
    }

    // Keep your existing helper methods, but make them private if they are only used here
    private static ExternalSystemResponse makeCallout(String requestData) {
        HttpRequest req = new HttpRequest();
        req.setEndpoint('https://api.externalsystem.com/service');
        req.setMethod('POST');
        req.setHeader('Content-Type', 'application/json');
        req.setBody(requestData);
        req.setTimeout(120000);

        Http http = new Http();
        HttpResponse res;
        
        res = http.send(req);
        if (res.getStatusCode() == 200) {
            return parseResponse(res.getBody());
        } else {
            throw new ExternalSystemException('Error from external system: ' + res.getStatusCode() + ' ' + res.getStatus());
        }
    }

    private static ExternalSystemResponse parseResponse(String responseBody) {
        return (ExternalSystemResponse) JSON.deserialize(responseBody, ExternalSystemResponse.class);
    }

    public class ExternalSystemException extends Exception {}

    public class ExternalSystemResponse {
        public Boolean success;
        public String Message;
        public Map<String, Object> data;
    }

}