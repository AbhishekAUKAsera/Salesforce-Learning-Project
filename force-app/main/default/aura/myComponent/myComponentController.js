({
    getNumbers : function(component, event, helper) {
		var Numbers = [];
        for(var i = 0; i < 20; i++)
        {
            Numbers.push({
                value : i
            });
        }
        component.set('v.numbers', Numbers);
    }
})