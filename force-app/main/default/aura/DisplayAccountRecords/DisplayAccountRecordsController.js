({
    showAllAccounts : function(component, event, helper) {
        var col = 
            [
                {label:"Account Name", fieldName: "Name", type:"Text"},
                {label:"Phone", fieldName: "Phone", type:"Text"},
                {label:"Industry", fieldName: "Industry", type:"Text"},
                {label:"Rating", fieldName:"Rating", type:"Text"}
            ];
        component.set('v.Columns', col);
        var action = component.get('c.AcountList');
        action.setCallback(this, function(response){
            var state = response.getState();
            if(state === 'SUCCESS')
            {
                var responsevalue = response.getReturnValue();
                component.set('v.Accounts', responsevalue);
            }            
        });
        $A.enqueueAction(action);
    }
})