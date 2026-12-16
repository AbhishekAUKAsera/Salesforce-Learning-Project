trigger AccountTriggerEx13 on Account (before insert) {
    if(Trigger.isBefore && Trigger.isInsert){
        for(Account acc : Trigger.new){
            if(acc.Copying_Billing_to_Shipping__c == true){
                acc.ShippingStreet = acc.billingstreet;
                acc.ShippingCity = acc.BillingCity;
                acc.ShippingPostalCode = acc.billingPostalCode;
                acc.Shippingstate = acc.BillingState;
                acc.ShippingCountry = acc.BillingCountry;
            }
        }
    }
}