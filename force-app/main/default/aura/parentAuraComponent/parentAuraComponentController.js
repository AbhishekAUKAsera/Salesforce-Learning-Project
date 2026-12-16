({
	doClick : function(component, event, helper) 
    {
        var childComp = component.find('childComp');
        childComp.child('Hi I am from Parent Component'); //child is the name of the aura:method in childAuraComponent.
	},
    doHandle: function(component, event, helper) 
    {
        alert('I AM IN PARENT COMPONENT');
    }
})