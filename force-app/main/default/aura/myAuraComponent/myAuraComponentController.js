({
    greetingHandler : function(component, event, helper) {

        var message = component.find("greetingService").greetings();
        component.set("v.message", message);

    }
})