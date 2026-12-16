public class OpportunityTriggerHandler {
    
    /*
*Develop an Apex Trigger on Opportunity so that if the discount and amount field is not blank
To Calculate the Discount use the below formula
Decimal discount = (Discount * Amount) / 100;
To calculate the Discounted Amount
Decimal discountedAmount = Amount - Discount;
*/
    public static void handleBeforeInsert(List<Opportunity> lstOpportunity){
        for(Opportunity opp : lstOpportunity){
            if(opp.Amount != null && opp.Discount_Percentage__c != null){
                Decimal Discount = (opp.Amount * opp.Discount_Percentage__c) / 100;
                Decimal DiscountedAmount = opp.Amount - Discount;
                opp.Discounted_Price__c = DiscountedAmount;
            }
        }
    }
//In Dispatcher Whenever we need to pass the map we will pass it by typecasting the Same as below (Map<Id, Opportunity>)..
    public static void handleBeforeUpdate(List<Opportunity> newOpportunityList, Map<Id, Opportunity> oldRecordMap){
        for(Opportunity newopp : newOpportunityList){
            Opportunity oldOpp = oldRecordMap.get(newopp.Id);
            if(oldOpp.StageName == 'closed Won' && newopp.StageName == 'closed Won' && oldOpp.Amount <> newopp.Amount){
                newopp.Amount.AddError('Amount cannot be changed once the Stage is Set to Closed Won as per Opportunity Trigger.');
            }
            if(oldOpp.StageName == 'closed Won' && newopp.StageName == 'closed Won' && oldOpp.Discount_Percentage__c <> newopp.Discount_Percentage__c){
                newopp.Amount.AddError('Discount cannot be changed once the Stage is Set to Closed Won as per Opportunity Trigger.');
            }     
        }
    }
}