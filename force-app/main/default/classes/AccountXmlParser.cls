/*Parse a XML containing list of Account records and insert those account records in salesforce
<Accounts>
	<Account>
		<Name>Acme Corporation</Name>
		<Type>Customer-Channel</Type>
		<Industry>Manufacturing</Industry>
	</Account>
	<Account>
		<Name>Widget Inc.</Name>
		<Type>Prospect</Type>
		<Industry>Retail</Industry>
	</Account>
</Accounts>
*/

@RestResource(urlMapping = '/AccountXMLService/*')
global class AccountXmlParser {
    
    @HttpPost
    global static void Parse(){
        List<Account> accounts = new List<Account>();
        
        String xml = RestContext.request.requestBody.toString();
        System.debug('xml Received ' + xml);
        
        Dom.Document doc = new Dom.document();
        doc.load(xml);
        
        Dom.XmlNode root = doc.getRootElement();
        System.debug('root ' + root);
        System.debug('root.getChildElements() ' + root.getChildElements());
        for(Dom.xmlNode accountNode : root.getChildElements()){
            System.debug('accountNode.getChildElements() ' + accountNode.getChildElements());
            Account account = new Account();
            for(Dom.xmlNode fieldNode : accountNode.getChildElements()){
                String fieldName = fieldNode.getName();
                System.debug('fieldName ' + fieldName);
                String fieldValue = fieldNode.getText();
                System.debug('fieldValue ' + fieldValue);
                if(fieldName == 'Id'){
                    account.Id = fieldValue;
                }else if(fieldName == 'Name'){
                    account.Name = fieldValue;
                }else if(fieldName == 'Type'){
                    account.Type = fieldValue;
                }else if(fieldName == 'Industry'){
                    account.Industry = fieldValue;
                }//add more fields as needed
            }
            accounts.add(account);
        }
        if(accounts.size() > 0){
            insert accounts;
        }
    }
}