({
	invoke : function(component, event, helper) {
		//Get the Record Id Attribute
		var record = component.get('v.recordId');
        //Get the Lightning event that opens a record in new Tab
        var redirect = $A.get('e.force:navigateToSobject');
        //Pass the record Id to the event
        redirect.setParams({'recordId' : record});
        //Open the record
        redirect.fire();
	}
})