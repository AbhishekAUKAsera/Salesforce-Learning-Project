/**
 * TwilioSmsController
 * Apex controller invoked from the sendSmsButton LWC to send an SMS
 * via the Twilio REST API.
 *
 * Credentials (Account SID, Auth Token, From Number) are stored in
 * the custom metadata type Twilio_Config__mdt (record: Default).
 *
 * A Remote Site Setting for https://api.twilio.com must exist,
 * OR (recommended) use a Named Credential and swap the endpoint below.
 */
public with sharing class TwilioSmsController {

    @TestVisible private static final String TWILIO_ENDPOINT =
        'https://api.twilio.com/2010-04-01/Accounts/{0}/Messages.json';

    @AuraEnabled
    public static String sendSms(String toNumber, String messageBody) {
        if (String.isBlank(toNumber) || String.isBlank(messageBody)) {
            throw new AuraHandledException('Recipient number and message are required.');
        }

        Twilio_Config__mdt cfg = getConfig();
        if (cfg == null
            || String.isBlank(cfg.Account_SID__c)
            || String.isBlank(cfg.Auth_Token__c)
            || String.isBlank(cfg.From_Number__c)) {
            throw new AuraHandledException(
                'Twilio configuration is missing. Please set up Twilio_Config__mdt (Default record).'
            );
        }

        String endpoint = String.format(TWILIO_ENDPOINT, new List<String>{ cfg.Account_SID__c });
        String authHeader = 'Basic ' + EncodingUtil.base64Encode(
            Blob.valueOf(cfg.Account_SID__c + ':' + cfg.Auth_Token__c)
        );

        String body = 'To=' + EncodingUtil.urlEncode(toNumber, 'UTF-8')
            + '&From=' + EncodingUtil.urlEncode(cfg.From_Number__c, 'UTF-8')
            + '&Body=' + EncodingUtil.urlEncode(messageBody, 'UTF-8');

        HttpRequest req = new HttpRequest();
        req.setEndpoint(endpoint);
        req.setMethod('POST');
        req.setHeader('Authorization', authHeader);
        req.setHeader('Content-Type', 'application/x-www-form-urlencoded');
        req.setBody(body);
        req.setTimeout(60000);

        Http http = new Http();
        HttpResponse res;
        try {
            res = http.send(req);
        } catch (Exception e) {
            throw new AuraHandledException('HTTP callout failed: ' + e.getMessage());
        }

        Integer status = res.getStatusCode();
        String responseBody = res.getBody();

        if (status >= 200 && status < 300) {
            Map<String, Object> parsed =
                (Map<String, Object>) JSON.deserializeUntyped(responseBody);
            Object sid = parsed.get('sid');
            return sid == null ? '' : String.valueOf(sid);
        }

        // Try to extract Twilio error message
        String errMsg = 'Twilio API error (HTTP ' + status + ')';
        try {
            Map<String, Object> parsed =
                (Map<String, Object>) JSON.deserializeUntyped(responseBody);
            if (parsed.containsKey('message')) {
                errMsg += ': ' + String.valueOf(parsed.get('message'));
            }
        } catch (Exception ignore) {
            errMsg += ': ' + responseBody;
        }
        throw new AuraHandledException(errMsg);
    }

    @TestVisible
    private static Twilio_Config__mdt getConfig() {
        List<Twilio_Config__mdt> records = [
            SELECT Account_SID__c, Auth_Token__c, From_Number__c
            FROM Twilio_Config__mdt
            WHERE DeveloperName = 'Default'
            LIMIT 1
        ];
        return records.isEmpty() ? null : records[0];
    }
}