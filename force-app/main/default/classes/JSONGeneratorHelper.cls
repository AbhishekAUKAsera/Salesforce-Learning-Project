public class JSONGeneratorHelper 
{
    //Representing all Account records in one shot into the JSON Format
    Public static void AccountRecordsJSONGenerator(){
        //Get the Records from the Object
        List<Account> lstAccounts = [Select id, name, rating, industry, AnnualRevenue, type,
                                     phone, fax, active__c from Account
                                     order by name];
        
        //Create the JSONGenerator Object..
        System.JSONGenerator accGen = System.Json.createGenerator(true);
        
        accGen.writeStartObject();
        
        accGen.writeFieldName('AccountRecords');
        accGen.writeStartArray();
        
        if(!lstAccounts.isEmpty())
        {
            for(Account acc : lstAccounts)
            {
                //Represent each record in the form of an object..
                accGen.writeStartObject();
                
                accGen.writeIdField('ID', acc.Id);
                
                accGen.writeStringField('Name', acc.Name);
                
                //what if any of the field is empty/NULL for that we are verifying the condition..                         
                if(acc.Rating == null || acc.Rating == '')
                    accGen.writeNullField('Rating'); 	
                else
                    accGen.writeStringField('Rating', acc.Rating);
                
                if(acc.Industry == null || acc.Industry == '')
                    accGen.writeNullField('Industry');
                else
                    accGen.writeStringField('Industry', acc.Industry);
                
                //Numerical values can be compare with "Null" not with an empty string..                             
                if(acc.AnnualRevenue == null)
                    accGen.writeNullField('AnnualRevenue');
                else
                    accGen.writeNumberField('AnnualRevenue', acc.AnnualRevenue);  
                
                if(acc.Phone == null || acc.Phone == '')
                    accGen.writeNullField('Phone');
                else
                    accGen.writeStringField('Phone', acc.Phone);
                
                if(acc.Fax == null || acc.Fax == '')
                    accGen.writeNullField('Fax');
                else
                    accGen.writeStringField('Fax', acc.Fax);
                
                if(acc.Type == null || acc.Type == '')
                    accGen.writeNullField('Type');
                else
                    accGen.writeStringField('Type', acc.Type);
                
                if(acc.Active__c == null || acc.Active__c == '')
                    accGen.writeNullField('Active__c');
                else
                    accGen.writeStringField('Active__c', acc.Active__c);
                
                accGen.writeEndObject();
            }
        }
        
        accGen.writeEndArray();
        
        accGen.writeEndObject();
        //To Represent it on the debug log file..       
        System.debug('JSON Content is..: '+ accGen.getAsString());
    }
    
    //Passing Hard coded values
    public static void CreateJSONContent()
    {
        System.JSONGenerator leadGen = System.JSON.createGenerator(true);
        
        leadGen.writeStartObject();
        
        //leadGen.writeFieldName('FirstName');
        //leadGen.writeString('Laxman');
        leadGen.writeStringField('FirstName', 'Laxman');
        leadGen.writeStringField('LastName', 'Soni');
        leadGen.writeStringField('Company', 'IBM Inc.');
        leadGen.writeStringField('Title', 'Sales Manager');
        leadGen.writeStringField('Rating', 'Hot');
        leadGen.writeStringField('Industry', 'Manufacturing');
        leadGen.writeStringField('Phone', '9918854200');
        leadGen.writeStringField('Fax', '9910002378');
        leadGen.writeNumberField('AnnualRevenue', 6500000);
        leadGen.writeStringField('City', 'Agra');
        leadGen.writeDateField('BirthDate', Date.newInstance(1995, 09, 06));
        
        leadGen.writeEndObject();
        
        //getAsString() method to get the JSON content in String Format..
        System.debug('JSON Content is..: '+ leadGen.getAsString());
        
    }
    
}