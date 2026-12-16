public class GenerateJSONData {
    public static void generateJSONFormatDataWithArray(){
        JsonGenerator jsGen = JSON.createGenerator(true);
        jsGen.WriteStartObject();
        JsGen.WriteFieldName('ContactData');
        jsGen.WriteStartArray();
        for(Contact con : [SELECT Id, FirstName, LastName, Email, Phone FROM Contact Limit 5]){
            jsGen.WriteStartObject();
            if(con.FirstName != ''){
                 jsGen.WriteStringField('FirstName', con.FirstName);
            }
            if(con.LastName != ''){
             	jsGen.WriteStringField('LastName', con.LastName);   
            }
            if(con.Email != null){
             	jsGen.WriteStringField('Email', con.Email);   
            }
            if(con.Phone != null){
             	jsGen.WriteStringField('Phone', con.Phone);   
            }
            jsGen.WriteEndObject();
        }
        jsGen.WriteEndArray();
        jsGen.WriteEndObject();
        
        String jsonData = jsGen.getAsString();
         
        System.debug('json format Data==> ' + jsonData);
    }
}