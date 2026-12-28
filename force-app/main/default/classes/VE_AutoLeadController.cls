/*
 * This Apex Class will be responsible for getting all the selected lead records and then preparing the public variables which we will be passing 
 * to the flow as an input. “VE_AutoLeadController” use this as the name of your Apex Class and get the code from below Gist.
 */
public class VE_AutoLeadController 
{
    Public List<String> LeadIdsSet {get;set;}
    Public List<Lead> selectedLeadRecords {get;set;}
    
    Public VE_AutoLeadController(ApexPages.StandardSetController setController)
    {
        /*
        Because this page is used from a List View, Salesforce passes a StandardSetController, not a normal single-record controller. That allows access to all selected records using:
        setController.getSelected()
        */
        selectedLeadRecords = (Lead[])setController.getSelected();
        LeadIdsSet = new List<String>();
        
        for(Sobject sobj : setController.getSelected())
        {
            LeadIdsSet.add((String)sobj.get('Id')); //getSelected() will only give you id..
        }  
         //SOQL on Lead object if you need more fields
        selectedLeadRecords = [SELECT Id, Name, Company, Phone, Email, Rating FROM Lead WHERE Id IN : LeadIdsSet]; 
        /*
        This SOQL is needed because getSelected() mainly provides IDs. The page needs fields like Name, Email, Company, Phone, and Rating to display to the user.
        */    
    }

}