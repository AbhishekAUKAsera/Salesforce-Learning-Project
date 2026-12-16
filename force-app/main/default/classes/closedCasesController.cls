public with sharing class closedCasesController 
{
    @AuraEnabled(cacheable=true)
    Public static List<CaseWrapper> getClosedCases()
    {
        List<CaseWrapper> caseList = new List<CaseWrapper>();
        try
        {
            for(Case caseRecord : [Select Id, casenumber, Subject, Status from Case where Status != 'Closed' Limit 50])
            {
                CaseWrapper wrapper = new CaseWrapper(caseRecord);
                caseList.add(wrapper);
            }
        }
        catch(Exception e)
        {
            throw new AuraHandledException(e.getMessage());
        }
        return caseList;
    }
    @AuraEnabled
    public static void closeSelectedCases(String caseString)
    {
        try
        {
            List<CaseWrapper> caseList = (List<CaseWrapper>)JSON.deserialize(caseString, List<CaseWrapper>.class);
            List<Case> caseToUpdate = new List<Case>();
            for(CaseWrapper wrapper : caseList)
            {
                if(wrapper.isSelected == true)
                {
                    Case caseRecord = wrapper.CaseRecord;
                    caseRecord.Status = 'Closed';
                    caseToUpdate.add(caseRecord);
                }
            }
            update caseToUpdate;
        }
        catch(Exception e)
        {
            throw new AuraHandledException(e.getMessage());
        }        
    }
    Public class CaseWrapper
    {
        //Since we want these variable to be available in lightning component so we will use getter and setter.
        @AuraEnabled
        public Case CaseRecord{get;set;}
        @AuraEnabled 
        Public Boolean isSelected{get;set;}

        Public CaseWrapper(Case caseRecord)
        {
            this.isSelected = false;
            this.CaseRecord = caseRecord;
        }
        
    }
    
}