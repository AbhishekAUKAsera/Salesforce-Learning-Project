public with sharing class PostalDepartmentAPI {
    @AuraEnabled
    public static List<PostalResponseWrapper> postOfficeByPincode(string pincode){
        List<PostalResponseWrapper> postalList = new List<PostalResponseWrapper>();
        String EndPoint = 'https://api.postalpincode.in/pincode/';
        if(String.isNotBlank(pincode)){
            EndPoint  = EndPoint + pincode;
        }
        Http h = new Http();
        HttpRequest hreq = new HttpRequest();
        hreq.setEndPoint(EndPoint);
        hreq.setMethod('GET');
        hreq.setHeader('content-type', 'application/json');

        HttpResponse hresp = h.send(hreq);
        System.debug('****Hresp-Body*** ' + hresp.getBody());
        System.debug('****Hresp-StatusCode*** ' + hresp.getStatusCode());

        if(hresp.getStatuscode() == 200){
            JSONParser postalParser = JSON.createParser(hresp.getBody());
            postalParser.nextToken();
            while(postalParser.nextToken() != null){
                if(postalParser.getCurrentToken() == JSONTOKEN.START_ARRAY){
                    while(postalParser.nextToken() != null){
                        if(postalParser.getCurrentToken() == JSONTOKEN.START_OBJECT){
                            PostalResponseWrapper eachPostal = (PostalResponseWrapper)postalParser.readValueAs(PostalResponseWrapper.class);
                            eachPostal.PINCode = pincode;
                            postalList.add(eachPostal);

                            System.debug('EACHPOSTAL ' + eachPostal);
                        }
                    }
                }
            }
        }

        return postalList;
    }
    
    @AuraEnabled
    public static List<PostalResponseWrapper> postOfficeByBranchName(string branchName){
        List<PostalResponseWrapper> postalList = new List<PostalResponseWrapper>();
        String EndPoint = 'https://api.postalpincode.in/postoffice/';
        if(String.isNotBlank(branchName)){
            EndPoint  = EndPoint + branchName;
        }
        Http h = new Http();
        HttpRequest hreq = new HttpRequest();
        hreq.setEndPoint(EndPoint);
        hreq.setMethod('GET');
        hreq.setHeader('content-type', 'application/json');

        HttpResponse hresp = h.send(hreq);
        System.debug('****Hresp-Body*** ' + hresp.getBody());
        System.debug('****Hresp-StatusCode*** ' + hresp.getStatusCode());

        if(hresp.getStatuscode() == 200){
            JSONParser postalParser = JSON.createParser(hresp.getBody());
            postalParser.nextToken();
            while(postalParser.nextToken() != null){
                if(postalParser.getCurrentToken() == JSONTOKEN.START_ARRAY){
                    while(postalParser.nextToken() != null){
                        if(postalParser.getCurrentToken() == JSONTOKEN.START_OBJECT){
                            PostalResponseWrapper eachPostal = (PostalResponseWrapper)postalParser.readValueAs(PostalResponseWrapper.class);
                            //eachPostal.PINCode = pincode;
                            postalList.add(eachPostal);

                            System.debug('EACHPOSTAL ' + eachPostal);
                        }
                    }
                }
            }
        }

        return postalList;
    }
    
    public class PostalResponseWrapper{
        @AuraEnabled
        public String Name;
        @AuraEnabled
        public String Description;
        @AuraEnabled
        public String BranchType;
        @AuraEnabled
        public String DeliveryStatus;
        @AuraEnabled
        public String Circle;
        @AuraEnabled
        public String District;
        @AuraEnabled
        public String Division;
        @AuraEnabled
        public String Region;
        @AuraEnabled
        public String State;
        @AuraEnabled
        public String Country;
        @AuraEnabled
        public String PINCode;

    }
}