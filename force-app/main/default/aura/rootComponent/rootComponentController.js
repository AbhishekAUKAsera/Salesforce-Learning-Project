({
	handleEvent : function(component, event, helper) {
		alert('I am in root Component Controller.');
        event.stopPropagation();//so that event don't handle by others.
        //due to above line out put is first sourcecomponent, rootComponent thats it handle component will not execute..
	}
})