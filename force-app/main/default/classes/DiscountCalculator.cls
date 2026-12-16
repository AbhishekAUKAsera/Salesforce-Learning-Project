public with sharing class DiscountCalculator {
  public static Decimal getOpportunityDiscount(String recordId) {
    Opportunity opp = [SELECT Id, Type FROM Opportunity WHERE Id=:recordId];
    return DiscountCalculatorService.calculateDiscount(opp);
  }
}