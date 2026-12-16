public class RecursiveTriggerHandler 
{
    Public static Boolean isFirst = true;
    Public static void insertHandler(List<Contact> conList)
    {
        List<contact> clist = new List<Contact>();
        
        for(Contact c : conList)
        {
            Contact cobj = new Contact();
            cobj.FirstName = 'Recursive';
            cobj.LastName = 'Trigger';
            
            clist.add(cobj);
        }
        if(!clist.isEmpty())
        {
            insert clist;
        }
    }

}