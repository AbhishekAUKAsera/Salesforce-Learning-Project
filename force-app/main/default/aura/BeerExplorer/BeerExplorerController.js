({
	handleCompEvent : function(component, event, helper) {
		var searchParam = event.getParam('SearchText'); //attribute name from SearchEvent.
        //Calling Apex Class method through Javascript controller..
        var action = component.get('c.searchBeer'); //searchBeer method from BeerSearchAuraService..
        action.setParams({
            searchParam : searchParam
        });
        //Inorder to get the response from the server side we are using Callback..
        action.setCallback(this, function(response){
            var state = response.getState();
            if(state === 'SUCCESS'){
                var responseValue = response.getReturnValue();	
                console.log('responseValue ' , responseValue);
                component.set('v.BeerList', responseValue);
            }else{
                console.log(response.getError()); //if we are getting any errors then console them..
            }
        });
        $A.enqueueAction(action);
	}
})