public class ParserWrapper {
    
    Public static void ParseJson(){
        String jsonResponse = 
            '{"Customers":[' +
            '{' +
            '"Status":"Success",' +
            '"FirstName":"John",' + 
            '"LastName":"Smith",' +
            '"Email":"jsmith@somewhere.com",' +
            '"Phone":"703.555.1212"' +
            '},' +
            '{' +
            '"Status":"Success",' +
            '"FirstName":"Jane",' +
            '"LastName":"Doe",' +
            '"Email":"jdoe@somewhere.com",' +
            '"Phone":"540.555.1212"' +
            '},' +
            '{' +
            '"Status":"Error",' +
            '"Message":"No Michael Johnson found."' +
            '}' +
            '],' +
            '"Count":2' +
            '}';
        
        //First method to Deserialize:
        //----------------------------
       
        Map<String, Object> results = (Map<String, Object>)JSON.deserializeUntyped(jsonResponse);
        List<Object> CustomersList = (List<Object>)results.get('Customers');
        if(!CustomersList.isEmpty()){
            System.debug('CustomersList ' + CustomersList);
            System.debug('CustomersList[0] ' + CustomersList[0]);
            for(Object customer  : CustomersList){
                // now get attributes for this customer.
                System.debug('Customers in for ' + customer);
                Map<String, Object> customerAttributes = (Map<String, Object>)customer;
                System.debug('customerAttributes ' + customerAttributes);
                // now loop through our customer attributes.
                for (String attributeName : customerAttributes.keyset()) {
                    // handle response
                    System.debug('========> ' + attributeName + ' = ' + customerAttributes.get(attributeName));
                }
            }
        }
        object county = results.get('Count');
        System.debug(county);
        
         //Second method to Deserialize:
        //----------------------------
        Type resultType = Type.forName('CustomerResponse');
        CustomerResponse deserializeResults = (customerResponse)JSON.deserialize(jsonResponse, resultType);
        System.debug('==========> deserialize() results = ' + deserializeResults);
        
        
    }
}