//Prefix FirstName with Dr when new Lead is Created or Updated..
trigger LeadTrigger on Lead (before insert, before update) {
   /* if(Trigger.isBefore && Trigger.isInsert){
        for(Lead ld : Trigger.New){
            ld.firstName = 'Dr. ' + ld.firstName;
        }
    }*/
   
    if(Trigger.isBefore &&(Trigger.isInsert || Trigger.isUpdate))
    {        
        for(Lead ld : Trigger.New)
        {            
            if(ld.LeadSource == 'Web')
            {
                ld.Rating = 'Cold';
            }
            else
            {
               ld.Rating = 'Hot'; 
            }
          
            List<Contact> lstContacts = [Select id, FirstName, LastName, Email from Contact];
            for(Contact con : lstContacts)
            {
                if(ld.Email == con.Email)
                {
                    ld.AddError('You can\'t insert or update the Leads with the Email id already existing in Contacts Object Record..' + con.Id + con.FirstName);
                }
            }
        }
    }   

    //2nd way of checking Lead duplicate with contacts.
    Map<String, Contact> mapofContact = new Map<String, Contact>();
    List<Contact> con = [Select id, email from Contact];
    for(Contact c : con)
    {
        mapofContact.put(c.Email, c);
    }
    for(lead ld : Trigger.New)
    {
        if((ld.email != null) && (Trigger.isInsert || (ld.email != trigger.oldMap.get(ld.id).email)))
        {
            if(mapofContact.containsKey(ld.email))
            {
                ld.email.addError('Email Already Exists');
            }
        }
    }
}