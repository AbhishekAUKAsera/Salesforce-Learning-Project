({
	doInit : function(component, event, helper) {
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
            {label:'Phone', fieldName: 'phone', type:'phone'},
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