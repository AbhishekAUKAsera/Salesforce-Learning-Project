public class relationshipQueries {
    
    public static void relationshipmethod()
    {
        List<Beer__c> lstBeers = new List<Beer__c>();
        
        lstBeers = [SELECT Id, Name, Alcohol__c, Brewery_Id__c, Brewery_Name__c, Remaining_Quantity__c, 
                    (SELECT Id, Beer__c, Beer__r.Name, Order_Amount__c, Ordered_By__c, Ordered_Quantity__c from Beer_Orders__r) 
                    from Beer__c];
        
        if(!lstBeers.isEmpty()){
            for(Beer__c b : lstBeers){
                System.debug('beer ' + b);
                for(Beer_Order__c bd : b.Beer_Orders__r){
                    System.debug('Beer ORders ' + bd);
                }
            }
        }
    }
}