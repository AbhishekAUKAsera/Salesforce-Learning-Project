public with sharing class ApexTypesController {
    /*
    Why it is needed:

Apex cannot receive an arbitrary JS object directly. By giving the method a CustomWrapper parameter, Salesforce's Lightning serialization maps the JS object onto this Apex type automatically.
Every property must be @AuraEnabled — without it, the property is ignored during serialization and arrives as null in Apex.
The JS keys must match these property names exactly (someString, someInteger, someList, someInnerString, someInnerInteger).
The inner class exists because someList is a list of objects, not primitives — the LWC has to be able to send [{someInnerString: ..., someInnerInteger: ...}, ...].
    */
    @AuraEnabled(cacheable=true)
    public static String checkApexTypes(CustomWrapper wrapper) {
        // The values are based on the data that is defined in the
        // apexWireMethodWithComplexParams Lightning web component.
        String response =
            'You entered "' +
            wrapper.someString +
            '" as String, and "' +
            wrapper.someInteger +
            '" as Integer value. The list contained ' +
            wrapper.someList.size() +
            ' items.';
        return response;
    }
}