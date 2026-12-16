({
    addContact : function(component, event, helper) {
        var fName=component.get("v.firstName");
        var lName=component.get("v.lastName");
        var action = component.get('c.insertContact');
        action.setParams({
            parentAccountId : component.get("v.recordId"),
            firstName1 : fName,
            lastName1 :lName 
        });
        action.setCallback(this,function(response){
            var state=response.getState();
            if(state==="SUCCESS")
            {
                alert('Contact inserted successfully');               
            }
           
        });
        $A.enqueueAction(action);

    }
})