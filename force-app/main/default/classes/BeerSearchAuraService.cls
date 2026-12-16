public class BeerSearchAuraService {
    @AuraEnabled
    Public static List<Sobject> searchBeer(String searchParam)
    {
        string likeParam = '%' + searchParam + '%';
        String Query = '';
        if(searchParam != null)
        {
            Query = 'Select id, Name, Alcohol__c, Brewery_Id__c, Brewery_Name__c, Image__c, Price__c, Tags__c, Id__c, Remaining_Quantity__c, Total_Quantity__c from Beer__c where Name Like : likeParam limit 50';
        }
        else
        {
            Query = 'Select id, Name, Alcohol__c, Brewery_Id__c, Brewery_Name__c, Image__c, Price__c, Tags__c, Id__c, Remaining_Quantity__c, Total_Quantity__c from Beer__c';
        }        
        List<Sobject> sobjectlist = Database.query(Query);
        return sobjectlist;
    }

}