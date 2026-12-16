({
    addContact : function(component, event, helper) 
    {
        var fName = component.get("v.firstName");
        var lName = component.get("v.lastName");
        var action = component.get('c.insertContact');
        var recordID=component.get("v.recordId");
        var allValid = component.find("contactField").reduce(function (validFields,inputCmp) 
        {
            inputCmp.reportValidity();
            return validFields && inputCmp.checkValidity();
        }, true);
        action.setParams({
            parentAccountId:recordID,
            firstName1:component.get("v.firstName"),
            lastName1:component.get("v.lastName"),
            email:component.get("v.email")
        });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                alert('Contact inserted successfully');
            } else if (state === "INCOMPLETE") {
                
            } else if (state === "ERROR") {
               
            }
        });
        $A.enqueueAction(action);
    }
})