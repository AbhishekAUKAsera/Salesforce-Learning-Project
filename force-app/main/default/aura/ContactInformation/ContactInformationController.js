({
    addContact : function(component, event, helper) {
        var fname = component.get('v.firstName');
        var lname = component.get('v.lastName');
        var action = component.get('c.insertContact');
        var recordId = component.get('v.recordId');
        action.setParams({
            parentAccountId : recordId,
            firstName1 : fname,
            lastName1 : lname,
            email : component.get('v.email')
        });
        action.setCallback(this,function(response){
            var state = response.getState();
            if(state === 'SUCCESS'){
                alert('Contact Inserted Successfully');
            }
            else if(state === 'INCOMPLETE'){
                alert('Server Error, Check your Internet Connection');
            }
            else if(state === 'ERROR'){
                alert('IN ERROR STATE');
                var toastEvent = $A.get('e.force:showToast');
                var errorMessageToDisplay = '';
                var errors = response.getError();
                console.log('errors ' + JSON.stringify(errors));

                if(errors){
                    for(var j=0; j<errors.length; j++){
                        if(errors[j].pageErrors){
                            console.log('errors[j].pageErrors ' + JSON.stringify(errors[j].pageErrors));
                            for (var i = 0; i < errors[j].pageErrors.length; i++) {
                                errorMessageToDisplay += (errorMessageToDisplay.length > 0 ? '\n' : '') + errors[j].pageErrors[i].message;
                            }
                        }
                        if (errors[j].fieldErrors) {
                            console.log('errors[j].fieldErrors ' + JSON.stringify(errors[j].fieldErrors));
                            for (var fieldError in errors[j].fieldErrors) {
                                var thisFieldError = errors[j].fieldErrors[fieldError];
                                for (var k = 0; k < thisFieldError.length; k++) {
                                    errorMessageToDisplay += (errorMessageToDisplay.length > 0 ? '\n' : '') + thisFieldError[k].message;
                                }
                            }
                        }
                    }
                    toastEvent.setParams({
                        title: 'Error',
                        type: 'error',
                        message: errorMessageToDisplay
                    });
                    toastEvent.fire();
                }
            }
        });
        $A.enqueueAction(action);
    }
})