public with sharing class DiscountCalculatorService {
  public static Decimal calculateDiscount(Opportunity Opt) {
    Discount_Calculation_Rule__mdt discountRule = [
      SELECT Discount_Formula__c
      FROM Discount_Calculation_Rule__mdt
      WHERE DeveloperName = 'StandardDiscount'
      LIMIT 1
    ];

    FormulaEval.FormulaBuilder builder = Formula.builder()
      .withType(Opportunity.SobjectType)
      .withReturnType(FormulaEval.FormulaReturnType.INTEGER)
      .withFormula(discountRule.Discount_Formula__c);

    FormulaEval.FormulaInstance instance = builder.build();
    return (Decimal) instance.evaluate(Opt);
  }
}