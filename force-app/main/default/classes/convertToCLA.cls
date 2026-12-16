public class convertToCLA {
    
    public void convertType(String phoneNumber){
        List<Contact> contacts = new List<Contact>();
        List<Lead> leads = new List<Lead>();
        List<Account> accounts = new List<Account>();
        List<List<Sobject>> results = [FIND :phoneNumber IN phone FIELDS
                                       RETURNING Contact(Id, phone, FirstName, LastName),
                                       Lead(Id, FirstName, LastName, Phone),
                                       Account(Id, Name, Phone)];
        
        List<Sobject> Records = new List<Sobject>();
        Records.addAll(results[0]);//add Contact results to our results super-set
        Records.addAll(results[1]);//add Lead results
        Records.AddAll(results[2]);//add Account Results
        
        if(!Records.isEmpty()){
            for(integer i = 0; i < Records.size(); i++){
                sobject record = Records[i];
                if(record.getSobjectType() == Contact.SobjectType){
                    contacts.add((contact)record);
                }else if(record.getSobjectType() == Lead.SobjectType){
                    leads.add((lead)record);
                }else if(record.getSobjectType() == Account.SobjectType){
                    accounts.add((account)record);
                }
            }
        }
    }
    
}