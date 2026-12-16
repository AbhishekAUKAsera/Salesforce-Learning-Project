({
    doSave : function(component, event, helper) {
        var action = component.get('c.createContact');//getting the object of Action class.passing the name of the method that is inside the
        //ContactListController class.
        var contactcreat = component.get('v.CreateContact');
        var validContact = component.find('contactForm').reduce(function (validSoFar, inputCmp){
            inputCmp.showHelpMessageIfInvalid();//Shows the help message if the form control is in an invalid state.
            inputCmp.set('v.validity', {valid:false, badInput:true});            
            return validSoFar && inputCmp.get('v.validity').valid;
        }, true);
       // alert(validContact); //It will return true when value for all lightning:inputs Provided otherwise return false..
        if(validContact)
        {
            if(contactcreat.FirstName === null || contactcreat.FirstName === '' || contactcreat.FirstName === undefined)
            {
                alert('Please input First Name');
                return;
            }
            action.setParams({
                con:component.get('v.CreateContact'),
                AccountId:component.get('v.AccountId')
            });
            action.setCallback(this, function(response){
                var state = response.getState();
                if(state === 'SUCCESS' || state === 'DRAFT')
                {
                    var responseValue = response.getReturnValue();
//Getting the Component and firing the Component from Child Component to get the updated contact..
                    var componentEvent = component.getEvent('quickContact'); //name attribute value from aura:registerEvent from QuickContact Component.
                    componentEvent.setParams ({ //in order to set the parameter/attribute value of the QuickContactEvent.
                        ContactRecord : responseValue //ContactRecord attribute name from QuickContactEvent.
                    });
                    componentEvent.fire(); //Fires the Event..
//In order to get the value of component event in parent component we will use aura:handler in parent component..
                }
                else if(state === 'INCOMPLETE')
                {    
                }
                else if(state === 'ERROR')
                {
                  var errors = response.getError(); //Array of Error
                  console.log('Error '+ errors);
                  console.log('errors are..: ', errors[0].duplicateResults);
                  console.log('errors are..: ', errors[0].fieldErrors);
                  console.log('errors are..: ', errors[0].pageErrors[0].message);
                  component.set('v.ErrorMessage', errors[0].pageErrors[0].message);
                  if(errors || errors[0].messsage)
                  {
                  }
                }
                
            },'ALL');
            $A.enqueueAction(action);            
        }
        else
        {
            component.set('v.ErrorMessage', 'Please Input all the Inputs'); 
            console.log('Please Input all the Inputs I am in Else block');
        }
        
    }
})