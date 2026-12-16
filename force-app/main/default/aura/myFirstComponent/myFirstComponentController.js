({
	doCreateMap : function(component, event, helper) {
		var map = [];
        for(var i = 0; i < 10; i++)
        {
            map.push(
                {
                    key:i, 
                    value:'Test' + i
                }
            );
        }
        component.set('v.MapVar', map);
	},
    
    getString : function(component, event, helper){
        var action = component.get('c.getStringArray');
        action.setCallback(this, function(response){
            var state = response.getState();
            if(state === 'SUCCESS')
            {
               var stringitems = response.getReturnValue();
                component.set('v.favoriteColors', stringitems);
            }
        });
        $A.enqueueAction(action);
    }
})