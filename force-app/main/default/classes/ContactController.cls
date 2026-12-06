/**
 * ContactController.cls
 * 
 * Apex controller providing server-side data to the contactCard LWC.
 * Methods annotated with @AuraEnabled(cacheable=true) can be used
 * with the Lightning Data Service wire adapters.
 */
public with sharing class ContactController {

    /**
     * getContacts - returns a list of contacts.
     * cacheable=true enables client-side caching via LDS.
     */
    @AuraEnabled(cacheable=true)
    public static List<ContactWrapper> getContacts() {
        List<Contact> contacts = [
            SELECT Id, Name, Email, Phone, Account.Name
            FROM Contact
            WHERE IsDeleted = false
            ORDER BY Name
            LIMIT 50
        ];

        List<ContactWrapper> result = new List<ContactWrapper>();
        for (Contact c : contacts) {
            result.add(new ContactWrapper(
                String.valueOf(c.Id),
                c.Name,
                c.Email,
                c.Phone,
                c.Account != null ? c.Account.Name : ''
            ));
        }
        return result;
    }

    /**
     * ContactWrapper - serializable wrapper exposing contact fields
     * in camelCase to match the LWC datatable fieldName values.
     */
    public class ContactWrapper {
        @AuraEnabled public String id;
        @AuraEnabled public String name;
        @AuraEnabled public String email;
        @AuraEnabled public String phone;
        @AuraEnabled public String account;

        public ContactWrapper(String id, String name, String email,
                              String phone, String account) {
            this.id = id;
            this.name = name;
            this.email = email;
            this.phone = phone;
            this.account = account;
        }
    }
}
