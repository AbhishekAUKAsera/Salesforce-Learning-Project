public class AcountGeocodingJob implements Database.Batchable<sObject>, Database.AllowsCallouts {
    public Database.QueryLocator start(Database.BatchableContext bc) {
        return Database.getQueryLocator(
            'SELECT BillingStreet,BillingCity,BillingState,BillingCountry,BillingPostalCode FROM Account'
        );
    }
    
    public void execute(Database.BatchableContext bc, List<Account> records) {

        List<Account> updateAccounts = new List<Account>();

        for (Account account : records) {
            
            HttpRequest req = new HttpRequest();
            String urlParameters = '';
            /* Avoid using street as the api does not have info of all streets
             * (String.isNotBlank(account.BillingStreet)){
                urlParameters += '&street='+EncodingUtil.urlEncode(account.BillingStreet, 'UTF-8');
            }*/
            if(String.isNotBlank(account.BillingCity)){
                urlParameters += '&city='+EncodingUtil.urlEncode(account.BillingCity, 'UTF-8');
            }
            if(String.isNotBlank(account.BillingCountry)){
                urlParameters += '&county='+EncodingUtil.urlEncode(account.BillingCountry, 'UTF-8');
            }
            if(String.isNotBlank(account.BillingState)){
                urlParameters += '&state='+EncodingUtil.urlEncode(account.BillingState, 'UTF-8');
            }
            if(String.isNotBlank(account.BillingPostalCode)){
                urlParameters += '&postalcode='+EncodingUtil.urlEncode(account.BillingPostalCode, 'UTF-8');
            }
            
            String url = 'https://nominatim.openstreetmap.org/search?format=json&limit=1' +
                urlParameters;
            
            req.setEndpoint(
                url
            );
            
            req.setMethod('GET');
            
            Http http = new Http();
            HTTPResponse res = http.send(req);
            System.debug(res.getBody());
            
            List<GeoData> geoData;
            try {
                geoData = (List<GeoData>) JSON.deserialize(
                    res.getBody(),
                    List<GeoData>.class
                );  
            } catch (Exception ex) {
                System.debug('Exception : ' + ex);
            }
            if (geoData != null && geoData.size() == 1) {
                updateAccounts.add(
                    new Account(
                        Id = account.Id,
                        BillingLatitude = Decimal.valueOf(geoData[0].lat),
                        BillingLongitude = Decimal.valueOf(geoData[0].lon)
                    )
                );
            }
        }
        
        update updateAccounts;
    }
    
    public void finish(Database.BatchableContext bc) {
        // execute any post-processing operations
    }
    
    public class GeoData {
        public String lat{get;set;}
        public String lon{get;set;}
    }
}