({
	HandleNext : function(component, event, helper) {
		alert('I am here in Aura Application in HandleNext Method');
        var details = event.getParam('testMessage'); //this we are fetching from paginator.js
        console.log('Details ' , details.get('testMessageprev'));
	},
    HandlePrevious : function(component, event, helper) {
		alert('I am here in Aura Application in HandlePrevious Method');
        var details = event.getParam('testMessagenext'); //this we are fetching from paginator.js
        console.log('Details ' , details);
	},
})