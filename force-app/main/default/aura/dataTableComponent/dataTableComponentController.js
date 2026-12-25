({
	doInit : function(component, event, helper) {
        // The platform automatically sets the 'recordId' attribute,
        // but you can also grab it from the event for safety:
        var theRecordId = event.getParam('recordId') || component.get("v.recordId");
        
        if (theRecordId) {
            // e.g., pass it to the Apex controller
            helper.getContactsHelper(theRecordId);
        } else {
            console.log('No record Id available – component not on a record page');
        }
       //This logic is so that user must select atleast 1 record.
        component.set('v.validate', function(){
            var userInput = component.get('v.selectedRowsList');
            console.log('userInput ' + userInput);
            if(userInput && userInput.length > 0){
                return {isValid : true};
            }else{
                return {isValid : false, errorMessage : 'A value is required.'};
            }
        });
        //Here we are setting columns so that we can display the data in the form of table.
        component.set('v.columns', [
            {label:'Contact Name', fieldName: 'Name', type:'text'},
            {label:'Phone', fieldName: 'Phone', type:'phone'},
            {label:'Email', fieldName: 'Email', type:'email'} 
        ]);
        helper.getData(component);
	},
    getSelectedRecord : function(component, event, helper) {
        var selectedRows = event.getParam('selectedRows');
        console.log('SELECTEDROWS ' + JSON.stringify(selectedRows));
        component.set('v.selectedRowsList', selectedRows);
        let ids;
        for(var i=0; i<selectedRows.length; i++){
            if(!ids){
                ids = selectedRows[i].Id;
            }else{
                ids += ','+selectedRows[i].Id;
            }
        }
        component.set('v.selectedRows', ids);		
	}
})