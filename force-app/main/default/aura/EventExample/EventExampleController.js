({
	doChange : function(component, event, helper) 
    {
        alert('VALUE CHANGED');	
	},
    ChangeValue : function(component, event, helper) 
    {
        component.set('v.test', 'Setting the Value from ChangeValue function');
        //component.getEvent(''); //this is how we get Component event.
        var aeEvent = $A.get('e.c:aeEvent'); //This is how we fetch Application event in Javascript.
        aeEvent.fire();
    },
    doInit : function(component, event, helper) 
    {
        component.set('v.test', 'Setting the Value from ChangeValue function');
    }
})