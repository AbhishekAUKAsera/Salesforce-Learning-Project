trigger rolluponContact on Contact (after insert, after update, after delete, after undelete) 
{
    if(Trigger.isInsert || Trigger.isUpdate || trigger.isDelete || trigger.isUndelete)
    {
        Countcontact.countContacts(Trigger.New, Trigger.old);
    }

}