public class ERPSyncQueueable implements Queueable, Database.AllowsCallouts {
    
    // Complex data type (List of sObjects) passed directly 
    // instead of just primitive ID strings.
    private List<Opportunity> opportunitiesToSync;
    
    // Constructor receives the records directly from the trigger
    public ERPSyncQueueable(List<Opportunity> opps) {
        this.opportunitiesToSync = opps;
    }
    
    // The execute method runs in a separate background thread
    public void execute(QueueableContext context) {
        
        // 1. Gather the Opportunity IDs to query related Line Items
        Set<Id> oppIds = new Set<Id>();
        for (Opportunity opp : opportunitiesToSync) {
            oppIds.add(opp.Id);
        }
        
        // 2. Query the Opportunity Line Items 
        // (Child records aren't available in Trigger.new, so we query them here)
        List<Opportunity> oppsWithItems = [
            SELECT Id, Name, Amount, 
                   (SELECT Id, Product2.Name, Quantity, UnitPrice FROM OpportunityLineItems)
            FROM Opportunity 
            WHERE Id IN :oppIds
        ];
        
        // 3. Process the callouts (Simulated ERP Integration)
        List<Opportunity> oppsToUpdate = new List<Opportunity>();
        
        for (Opportunity opp : oppsWithItems) {
            // Construct the JSON payload for the external ERP
            String payload = JSON.serialize(opp);
            
            // Make the HTTP Callout
            Http http = new Http();
            HttpRequest request = new HttpRequest();
            request.setEndpoint('callout:SAP_ERP_Credentials/api/invoices');
            request.setMethod('POST');
            request.setHeader('Content-Type', 'application/json');
            request.setBody(payload);
            
            try {
                HttpResponse response = http.send(request);
                
                // 4. Handle the response and update the Salesforce record
                if (response.getStatusCode() == 201) {
                    // Assuming the ERP returns a JSON with an "invoiceId"
                    Map<String, Object> results = (Map<String, Object>) JSON.deserializeUntyped(response.getBody());
                    
                    // Update the Opportunity with the new external ID
                    oppsToUpdate.add(new Opportunity(
                        Id = opp.Id,
                        ERP_Invoice_Id__c = (String) results.get('invoiceId')
                    ));
                }
            } catch (Exception e) {
                // In a production environment, log this to a custom Error Log object
                System.debug('Callout failed: ' + e.getMessage());
            }
        }
        
        // 5. Commit updates back to Salesforce
        if (!oppsToUpdate.isEmpty()) {
            update oppsToUpdate;
        }
    }
}