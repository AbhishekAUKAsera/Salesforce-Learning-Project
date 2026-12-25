// force-app/main/default/aura/dataTableComponent/Controller.js
({
    doInit : function(component, event, helper) {
        // 1️⃣ Get the record Id that the Flow passed us
        var recordId = component.get("v.recordId");
        if (!$A.util.isEmpty(recordId)) {
            // 2️⃣ Call the Apex method
            var action = component.get("c.getContacts");
            action.setParams({ recordId: recordId });
            action.setCallback(this, function(a) {
                if (a.getState() === "SUCCESS") {
                    // 3️⃣ Put the returned list into the "data" attribute
                    component.set("v.data", a.getReturnValue());

                    // 4️⃣ Define the columns (you could also do this in markup)
                    var columns = [
                        {label: 'Name',          fieldName: 'Name',          type: 'text'},
                        {label: 'Phone',         fieldName: 'Phone',         type: 'phone'},
                        {label: 'Email',         fieldName: 'Email',         type: 'email'},
                        {label: 'Title',         fieldName: 'Title',         type: 'text'}
                    ];
                    component.set("v.columns", columns);
                }
                else {
                    console.error('Apex error: ', a.getError());
                }
            });
            $A.enqueueAction(action);
        }
        else {
            console.warn('No recordId passed to the component – check the Flow input parameters.');
        }
    },

    // Called when the user selects/deselects rows in the datatable
    getSelectedRecord : function(component, event, helper) {
        var selectedRows = event.getParam('selectedRows');
        var selectedIds = [];
        for (var i = 0; i < selectedRows.length; i++) {
            selectedIds.push(selectedRows[i].Id);
        }
        // Return a comma‑separated string back to the Flow
        component.set("v.selectedRows", selectedIds.join(","));
    }
})