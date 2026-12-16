public class SearchIndianPostalBranchesController 
{
//we are taking this list collection because in a single array multiple branches records are there    
    Public static List<PostalBranchDetails> lstBranches = new List<PostalBranchDetails>();
    
    Public static String PostalResponseJSON;
    Public static List<string> lstString = new List<string>();
    
    @AuraEnabled
    Public static List<String> SearchPostalBranches(string PostalPincode)
    {  
        if(PostalPincode != null && PostalPincode != '')
        {
            String endPointURL = 'https://api.postalpincode.in/pincode/'+ PostalPincode;
            
            Http postalHttp = new Http();
            
            HttpRequest postalRequest = new HttpRequest();
                postalRequest.setEndpoint(endPointURL);
                postalRequest.setMethod('GET');
                postalRequest.setTimeout(20000);
      
  //with the getBody() method we are collecting the response..      
           HttpResponse postalResponse = postalHttp.send(postalRequest);
             System.debug('postalResponse '  + postalResponse);
           PostalResponseJSON = postalResponse.getBody(); 
            
            System.debug('PostalResponseJSON '  + PostalResponseJSON);
     
            
           //Parse the JSON Content and represent in the Tabular format..
           System.JSONParser pParser = System.JSON.createParser(postalResponse.getBody());
            
            while(pParser.nextToken() != null)
            {
                if(pParser.getCurrentToken() == JsonToken.FIELD_NAME && pParser.getText() == 'Message')
                {
                    pParser.nextToken();
                    System.debug('JSON Response Message is..: '+ pParser.getText());
                }
                if(pParser.getCurrentToken() == JsonToken.FIELD_NAME && pParser.getText() == 'Status')
                {
                    pParser.nextToken();
                    System.debug('Response Status is..: '+pParser.getText());
                }
                if(pParser.getCurrentToken() == Jsontoken.FIELD_NAME && pParser.getText() == 'PostOffice')
                {
                    pParser.nextToken();
                    if(pParser.getCurrentToken() == JsonToken.START_ARRAY)
                    {
                        pParser.nextToken();
//we have use while loop here because we have so many objects are here..
                        while(pParser.getCurrentToken() == Jsontoken.START_OBJECT)
                        {
//here we are collecting the value and converting into  my own type PostalBranchDetails from object type.
                            PostalBranchDetails branch = (PostalBranchDetails)pParser.readValueAs(PostalBranchDetails.Class);
                            lstBranches.add(branch);
                            pParser.nextToken();
                            lstString.add(JSON.serialize(branch));
                        }
                    }
                }
            }
            
        }
        return lstString;
    }
}