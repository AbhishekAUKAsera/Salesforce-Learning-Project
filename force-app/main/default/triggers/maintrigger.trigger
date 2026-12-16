trigger maintrigger on Contact (after insert) 
{
    Map<Id, Contact> IdContactMap = new Map<Id, Contact>();
    for(Contact con : Trigger.new)
    {
        if(con.email != null)
        {
            IdContactMap.Put(con.id, con);
        }
    }
    if(IdContactMap.size() > 0)
    {
        database.executeBatch(new MailToNewContact(IdContactMap));  
    }
}