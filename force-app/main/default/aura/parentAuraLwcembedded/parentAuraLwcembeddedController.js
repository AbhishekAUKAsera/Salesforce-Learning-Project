({
    handleClick : function(component, event, helper) {

        var name = event.getParam('Name');
        var city = event.getParam('City');
        console.log('NAME in aura ' + name);
        component.set("v.name", name);
        component.set("v.city", city);
         
        //fire toast message
        var toastEvent = $A.get("e.force:showToast");
        toastEvent.setParams({
            "mode" : 'sticky',
            "title" : "Success",
            "message" : 'call from LWC component',
            "type" : "success"
        });
        toastEvent.fire();

    }
})