public with sharing class DiscountService {
	/**
     * Calculates discounted price and returns a user-facing message.
     *
     * @param prod      The Product2 record (must have Family populated)
     * @param listPrice The standard list price of the product
     * @return A Map<String, Object>:
     *   - 'discountedPrice': Decimal
     *   - 'message'        : String
     */
    
    public static Map<String, Object> applyDiscount(product2 prod, Decimal listPrice){
        Decimal baseDiscount = 0;
        Product_Discount__mdt meta = [SELECT Discount_Percentage__c FROM Product_Discount__mdt WHERE Product_Family__c =: prod.family LIMIT 1];
        if(meta != null){
            baseDiscount = meta.Discount_Percentage__c;
        }
        //fetching the custom setting data
        Discount_Override__c overrideCS = Discount_Override__c.getInstance();
        System.debug('OverrideCS ' + overrideCS);
        if(overrideCS != null && overrideCS.Override_Discount__c != null){
            baseDiscount = overrideCS.Override_Discount__c;
        }
        Decimal discountedPrice = listPrice * (1 - (baseDiscount / 100));
        
        String template = Label.Discount_Message;
        String message  = String.format(
            template,
            new List<String>{
                baseDiscount.setScale(2).format(),
                discountedPrice.setScale(2).format()
            }
        );
        
        return new Map<String, Object>{
            'discountedPrice' => discountedPrice.setScale(2),
            'message'         => message
        };
    }
    
}