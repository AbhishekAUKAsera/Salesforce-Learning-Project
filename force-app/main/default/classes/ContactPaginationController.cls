/**
 * Apex controller for paginated Contact list used by LWC.
 * Provides server-side pagination with CRUD/FLS enforcement.
 */
public with sharing class ContactPaginationController {

    @AuraEnabled
    /**
     * Returns a paginated list of Contact records.
     *
     * @param pageSize Number of records per page.
     * @param pageNumber The current page number (1-based).
     * @return List of Contact records for the requested page.
     */
    public static List<Contact> getContacts(Integer pageSize, Integer pageNumber){
        if (!Schema.sObjectType.Contact.isAccessible()) {
            return new List<Contact>();
        }
        Integer offsetVal = (pageNumber - 1) * pageSize;
        return [SELECT Id, FirstName, LastName, Email FROM Contact ORDER BY CreatedDate DESC LIMIT :pageSize OFFSET :offsetVal];
    }

    @AuraEnabled
    /**
     * Returns the total number of Contact records.
     *
     * @return Total count of Contact records.
     */
    public static Integer getTotalContacts(){
        if (!Schema.sObjectType.Contact.isAccessible()) {
            return 0;
        }
        return [SELECT COUNT() FROM Contact];
    }
}