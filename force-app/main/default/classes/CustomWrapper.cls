public with sharing class CustomWrapper {
    /*
    Why it is needed:

Apex cannot receive an arbitrary JS object directly. By giving the method a CustomWrapper parameter, Salesforce's Lightning serialization maps the JS object onto this Apex type automatically.
Every property must be @AuraEnabled — without it, the property is ignored during serialization and arrives as null in Apex.
The JS keys must match these property names exactly (someString, someInteger, someList, someInnerString, someInnerInteger).
The inner class exists because someList is a list of objects, not primitives — the LWC has to be able to send [{someInnerString: ..., someInnerInteger: ...}, ...].
    */
    @TestVisible
    class InnerWrapper {
        @AuraEnabled
        public Integer someInnerInteger { get; set; }
        @AuraEnabled
        public String someInnerString { get; set; }
    }

    @AuraEnabled
    public Integer someInteger { get; set; }
    @AuraEnabled
    public String someString { get; set; }
    @AuraEnabled
    public List<InnerWrapper> someList { get; set; }
}