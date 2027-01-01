({
    doInit : function(component, event, helper) {
        // Retrieve contacts during component initialization
        helper.loadContacts(component);
    },
    
    handleSelect : function(component, event, helper) {
        var contacts = component.get("v.contacts");
        var contactList = component.get("v.contactList");

        //Get the selected option: "Referral", "Social Media", or "All"
/*
event.getSource() → the exact component that fired the event, i.e. the lightning:select tag (thanks to aura:id="select" and the standard Aura behavior).
.get("v.value") → that component's current value, i.e. the option value the user picked: "Partner Referral", "Phone Inquiry", "Purchased List", "Web", "All", or "" (the placeholder).
*/
        var selected = event.getSource().get("v.value");
        console.log("Selected option: " + selected);
    
/*
The filter setup. filter is a new empty array that will hold the filtered result (never mutates the master list). k is a 
write index for filter. The loop walks every item in the master list one at a time; c is the current contact record.
*/
        var filter = [];
        var k = 0;
        for (var i=0; i<contactList.length; i++){
            var c = contactList[i];
            if (selected != "All"){
                if(c.LeadSource == selected) {
                    filter[k] = c;
                    k++; 
                }
            }
            else {
                   filter = contactList;
            }       
        }
        //Set the filtered list of contacts based on the selected option
        component.set("v.contacts", filter);
        helper.updateTotal(component);
    }
})