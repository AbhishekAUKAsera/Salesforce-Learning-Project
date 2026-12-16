({
    invoke : function(component, event, helper) {
        //Get the Record Id Attribute
        var record = component.get("v.recordId");
        console.log('RECORD ' + record);
        
        //Get the Lightning event that opens a record in a new tab
        if(record){
            var redirect = $A.get("e.force:navigateToSObject");
            
            //Pass the record Id to the event
            redirect.setParams({
                "recordId" : record,
                "slideDevName": "detail"
            });
            
            //Open the record
            redirect.fire();
        }
        else{
            console.log("No recordId provided.");
        }
    }
})