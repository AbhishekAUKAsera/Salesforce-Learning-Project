trigger LeadTriggerEx10 on Lead (before insert, before update) {
    Map<String, Contact> mapofContact = new Map<String, Contact>();
    List<Contact> allList = [Select id, Email from Contact];
    for(Contact con : allList){
        mapofContact.put(con.email, con);
    }
    if(Trigger.isBefore &&(Trigger.isInsert || Trigger.isUpdate)){
        for(lead l : Trigger.New){
            if((l.email != null) && ((Trigger.IsInsert) || (l.email != trigger.oldMap.get(l.id).Email))){
                if(mapofContact.containsKey(l.email)){
                    l.email.addError('Contact with the Same Email Id Already existing in the System');
                }
            }
        }
    }
}