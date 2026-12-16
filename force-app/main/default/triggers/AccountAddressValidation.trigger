trigger AccountAddressValidation on Account(/*before insert, before update*/after insert, after update) {
    /*for (Account acc : Trigger.new) {
        if (Trigger.isUpdate) {
            Account oldAcc = Trigger.oldMap.get(acc.Id);
            if (
                acc.BillingStreet == oldAcc.BillingStreet &&
                acc.BillingCity == oldAcc.BillingCity &&
                acc.Billingstate == oldAcc.BillingState &&
                acc.BillingPostalCode == oldAcc.BillingPostalCode &&
                acc.BillingCountry == oldAcc.BillingCountry
            ) {
                continue; //Skip if address hasn't changed
            }
        }
        String requestData = JSON.serialize(new Map<String, String>{'Street' => acc.BillingStreet, 'city' => acc.BillingCity, 'state' => acc.BillingState,
            'postalCode' => acc.BillingPostalCode, 'country' => acc.BillingCountry});
        System.debug('REQUEST DATA ' + requestData);
        try{
            ExternalSystemCallout.ExternalSystemResponse response = ExternalSystemCallout.makeCallout(requestData);
            if(! response.success){
                acc.addError('Address validation failed: ' + response.message);
            }else if (response.data != null) {
                // Update with standardized address if available
                if (response.data.containsKey('standardizedStreet'))
                    acc.BillingStreet = (String)response.data.get('standardizedStreet');
                if (response.data.containsKey('standardizedCity'))
                    acc.BillingCity = (String)response.data.get('standardizedCity');
                // ... etc for other fields
            }
        }catch (ExternalSystemCallout.ExternalSystemException e) {
            acc.addError('Unable to validate address: ' + e.getMessage());
        }
    }*/
   
    if (Trigger.isAfter && (Trigger.isInsert || Trigger.isUpdate)) {
        AccountTriggerHandler.handleAfterInsertUpdate(Trigger.new, Trigger.oldMap);
    }

}