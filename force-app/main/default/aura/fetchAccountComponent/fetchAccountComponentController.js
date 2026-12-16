({
    getAccounts : function(component, event, helper) {
        var action = component.get('c.getAccountList');
        action.setCallback(this, function(response){
            var state = response.getState();
            console.log('STATE ' + state);
            if(state === 'SUCCESS')
            {
                console.log('response.getReturnValue: ' + JSON.stringify(response.getReturnValue()));
                component.set('v.AccountObj', response.getReturnValue());
            }
        });
        $A.enqueueAction(action);
    }
})