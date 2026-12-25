({
    getContactsHelper : function (recordId) {
        // Call the Apex method you already have
        var action = component.get("c.getContacts");
        action.setParams({ recordId: recordId });
        action.setCallback(this, function (a) {
            if (a.getState() === "SUCCESS") {
                component.set("v.data", a.getReturnValue());
            } else {
                console.error('Apex error:', a.getError());
            }
        });
        $A.enqueueAction(action);
    }
})