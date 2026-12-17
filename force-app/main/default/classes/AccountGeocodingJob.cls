/*
 * When a Batch class runs, Salesforce serializes the entire class (saves its state) at the end of each execution chunk to pass it to the next one. 
 * You have declared system objects—Http, HttpRequest, and HttpResponse — as class-level instance variables. Salesforce cannot serialize these types 
 * of network objects, which causes the batch to crash immediately.
 * 
 * Key Fixes Explained
Removed Instance Variables: Http, HttpRequest, HttpResponse, and List<Account> were moved completely out of the class declaration and into the execute method. Local variables inside methods are not serialized between batch executions, entirely preventing your error.

Scoping urlParameters: By declaring String urlParameters = ''; inside the for(Account acc : records) loop, you guarantee that every Account starts with a clean slate instead of stacking parameters from previous accounts.

Added Header: Added req.setHeader('User-Agent', 'Salesforce Account Geocoding');. OpenStreetMap is a free service and requires applications to identify themselves to prevent abuse.

Added DML and HTTP Status Checks: Added a check for !updateAccounts.isEmpty() before calling update to save DML statements, and a res.getStatusCode() == 200 check to prevent JSON deserialization errors if the API returns a 403 Forbidden or 500 Server Error.
 */
public class AccountGeocodingJob implements Database.Batchable<Sobject>, Database.AllowsCallouts {

    // Removed class-level instance variables that were causing the Serialization error.
    
    public Database.QueryLocator start(Database.BatchableContext bc){
        return Database.getQueryLocator('SELECT Id, BillingCity, BillingState, BillingCountry, BillingPostalCode FROM Account');
    }
    
    public void execute(Database.BatchableContext bc, List<Account> records){
        // Move DML lists and HTTP setup inside the execute method
        List<Account> updateAccounts = new List<Account>();
        Http http = new Http();
        
        for(Account acc : records){
            // Reset URL parameters for EACH account to avoid string accumulation
            String urlParameters = ''; 
            
            if(String.isNotBlank(acc.BillingCity)){
                urlParameters += '&city=' + EncodingUtil.urlEncode(acc.BillingCity, 'UTF-8');
            }
            if(String.isNotBlank(acc.BillingCountry)){
                urlParameters += '&country=' + EncodingUtil.urlEncode(acc.BillingCountry, 'UTF-8');
            }
            if(String.isNotBlank(acc.BillingState)){
                urlParameters += '&state=' + EncodingUtil.urlEncode(acc.BillingState, 'UTF-8');
            }
            if(String.isNotBlank(acc.BillingPostalCode)){
                urlParameters += '&postalcode=' + EncodingUtil.urlEncode(acc.BillingPostalCode, 'UTF-8');
            }
            
            // Only perform callout if we actually have address data
            if(String.isNotBlank(urlParameters)) {
                String url = 'https://nominatim.openstreetmap.org/search?format=json&limit=1' + urlParameters;
                
                // Declare request and response objects locally
                HttpRequest req = new HttpRequest();
                req.setEndpoint(url);
                req.setMethod('GET');
                
                // Nominatim API strictly requires a User-Agent header
                req.setHeader('User-Agent', 'Salesforce Account Geocoding'); 
                
                try {
                    HttpResponse res = http.send(req);
//Response Status Code and Body => 200-> [{"place_id":434755084,"licence":"Data © OpenStreetMap contributors, ODbL 1.0. http://osm.org/copyright","osm_type":"relation","osm_id":7888990,"lat":"19.0549990","lon":"72.8692035","class":"boundary","type":"administrative","place_rank":16,"importance":0.7153284564294777,"addresstype":"city","name":"Mumbai","display_name":"Mumbai, Mumbai Suburban District, Maharashtra, India","boundingbox":["18.8921596","19.2694771","72.7760124","72.9817485"]}]
                    System.debug('Response Status Code and Body => ' + res.getStatusCode() + '-> ' + res.getBody());
                    if(res.getStatusCode() == 200) {
                        List<GeoData> geoData = (List<GeoData>) JSON.deserialize(res.getBody(), List<GeoData>.class);  
            //GEO DATA => (GeoData:[lat=19.0549990, lon=72.8692035])
                        System.debug('GEO DATA => ' + geoData);
                        // Use !isEmpty() which is safer and cleaner than .size() == 1
                        if (geoData != null && !geoData.isEmpty()) {
                            updateAccounts.add(new Account(
                                Id = acc.Id, 
                                BillingLatitude = Decimal.valueOf(geoData[0].lat),
                                BillingLongitude = Decimal.valueOf(geoData[0].lon)
                            ));
                        } 
                    } else {
                        System.debug('Callout failed with status: ' + res.getStatusCode() + ' Body: ' + res.getBody());
                    }
                } catch (Exception ex) {
                    System.debug('Exception : ' + ex.getMessage());
                }
            }
        }
        
        // Perform DML outside the loop
        if(!updateAccounts.isEmpty()){
            update updateAccounts;
            System.debug('Updated ' + updateAccounts.size() + ' Accounts successfully.');
        }
    }
    
    public void finish(Database.BatchableContext bc) {
        // execute any post-processing operations
    }
    
    public class GeoData {
        public String lat {get;set;}
        public String lon {get;set;}
    }
}