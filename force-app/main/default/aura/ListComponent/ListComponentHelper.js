({
	doInitHelper : function(component, event, helper) {
		
        // Calling apex method to fetch the records and passing Sobject name.
        var objAction = component.get("c.getSObjects");
        objAction.setParams({
            'strSObjectName' : component.get('v.strSobjectName'),
            'strFieldSetName' : component.get('v.strFieldSet')
        });
    	objAction.setCallback(this, function(objResponse) {
            var objState = objResponse.getState();
            if (objState === "SUCCESS") {
                
                // Assigning the list of records and columns to data and columns attributes respectively.
                var lstSobjectsWrapper = objResponse.getReturnValue();
                let lstColumnsFromFieldSet = [];
                for(let objRecord in lstSobjectsWrapper.lstFieldSets){
                    lstColumnsFromFieldSet.push(
                    	{
                            label: lstSobjectsWrapper.lstFieldSets[objRecord].strLabel, 
                         	fieldName: lstSobjectsWrapper.lstFieldSets[objRecord].strName, type: 'text',sortable:true
                        }
                    );
                }
                component.set('v.columns', lstColumnsFromFieldSet);
                component.set("v.data", lstSobjectsWrapper.lstSObjectRecords);
            } else if (objState === "ERROR") {
                
                // Error Handling.
            }
        });
        $A.enqueueAction(objAction);
	}
})