({
	doInit : function(component, event, helper) {
		var flow  = component.find('flowData');
        //Set input values in variables
        var inputVariables = [
            {
                name : 'recordId',
                type : 'String',
                value : component.get('v.recordId')
            }
        ];
        flow.startFlow('Screen_Flow_For_Aura', inputVariables);
	}
})