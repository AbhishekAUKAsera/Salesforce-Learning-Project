({
    myAction : function(component, event, helper) {
        var action = component.get('c.getAccounts');
        action.setCallback(this, function(response){
            var accResult = response.getReturnValue();
            component.set('v.accountResults', accResult);
        });
        $A.enqueueAction(action); //server side calling
    },
    handleOnClick : function(component, event, helper){
        event.preventDefault();
        const payload ={
//since we are using data-value in <a> tag in Publisher_Aura.cmp file so we use dataset.value if we are using 
//data-accountid then we are using dataset.accountid.
            recordId : event.target.dataset.value, 
            recordData : {value : "Message from AURA Component"},
            recordSource : "AURA" //recordsource is to identify which particular component.
        }
        component.find("accountMessageChannel").publish(payload); //pass the aura:id from the component file in lightning:messagechannel.
    }
})