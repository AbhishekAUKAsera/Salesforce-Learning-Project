({
	executeEvent : function(component, event, helper) 
    {
        alert('Application Event Source Controller.js');
        var applicationEvent = $A.get('e.c:ApplicationEvent');
        applicationEvent.fire();
		
	}
})