({
    doInit : function(component, event, helper) { //Page initially load
        /*Step 1*/
        var action = component.get('c.getContactList'); //action class return the array of objects./IT will return the object of Action class
        var recordid = component.get('v.recordId');
        console.log(recordid);
        //get return value return the value from the server
        /* optional */ /* step 2*/
        action.setParams({
            accountId : recordid
        });
        /* step 4 */
        action.setCallback(this, function(response){
            console.log(response);
            var state = response.getState();
            var responsevalue = response.getReturnValue();
            component.set('v.contactList', responsevalue);
            console.log('responsevalue', responsevalue);
        }, 'SUCCESS'); //SUCCESS, ERROR, ALL third parameter for setcallback. 
        /*step 3*/
        $A.enqueueAction(action, false);//It sends the request to the server..
        //false here means you dont want this action to be run in the background
    },
    //Redirect the Component to detail page of the record..
    doRedirect: function(component, event, helper){
        var eventSource = event.getSource(); //get the source component that fired the event.
        console.log('eventSource '+ eventSource);
        var id = eventSource.get('v.name');
        console.log('id '+ id);
        var navEvt = $A.get("e.force:navigateToSObject");
        console.log('navEvt '+ navEvt);
        navEvt.setParams({
            "recordId": id,
            "slideDevName": "detail"
        });
        navEvt.fire();
    },
    handleCompEvent: function(component, event, helper){
        var availablecontact = component.get('v.contactList'); //get the available list of contacts..
        var contactRecord = event.getParam('ContactRecord'); //get the ContactRecord param value from QuickContactController.js.
        console.log(contactRecord);
        availablecontact.push(contactRecord); //Pushing the new Contacts with the available contacts..
        component.set('v.contactList', availablecontact);
    }
})