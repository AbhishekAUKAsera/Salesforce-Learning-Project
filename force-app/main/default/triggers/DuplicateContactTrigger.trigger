trigger DuplicateContactTrigger on Contact (before insert, before update, after undelete) 
{
    List<contact> ContactList = new List<Contact>();
    Set<String> NewEmailSet = new Set<String>();
    Set<String> ExistingEmailSet = new Set<String>();
    if(Trigger.isBefore && (Trigger.isInsert || Trigger.isUpdate))
    {
        ContactList = Trigger.New;
    }
    if(Trigger.isAfter && Trigger.isUndelete)
    {
        ContactList = Trigger.New;
    }
    //Step 2: add new Emails into the Set..
    for(Contact con : ContactList)
    {
        if(con.Email != null)
        {
            NewEmailSet.add(con.Email);
        }
    }
    //Step 3: Make a SOQL on Existing Contact Records to get the Duplicate Records
    List<contact> ExistingContactList = [Select id, Email From Contact where Email in: NewEmailSet and Email != null];
    for(Contact con : ExistingContactList)
    {
        ExistingEmailSet.add(con.Email);
    }
    
    //step 4:
    for(Contact con : ContactList) //the list we are inserting or updating..
    {
        if(ExistingEmailSet.contains(con.Email))
        {
            con.Email.addError('message from DuplicateContactTrigger Duplicate Email is not Allowed..');            
        }
        else
        {
           ExistingEmailSet.add(con.Email);
            
//this we are checking Let suppose we are entering Bulk/Multiple records from Executive anonymous window with same Email Field or any other duplicate value..
            
            /*Contact con = new Contact(LastName='Duplicate', email='abhishek.kasera@ksolves.com');
            Contact con1 = new Contact(LastName='Duplicate Second', email='abhishek.kasera@ksolves.com');
            List<Contact> ContactList = new List<contact>{con, con1};
            insert ContactList; */
        }
    }
}