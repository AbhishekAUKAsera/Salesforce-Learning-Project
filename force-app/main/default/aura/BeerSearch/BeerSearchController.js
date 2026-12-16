({
	doSearch : function(component, event, helper) {
        //step1: get the event in the controller..
        var componentEvent = component.getEvent('BeerEvent');//name of Aura:RegisterEvent from BeerSearch.cmp.
        var searchParam = component.find('SearchInput').get('v.value');
        componentEvent.setParams({  //Setting the Value of SearchEvent Attribute from BeerSearch component Lightning input..
            SearchText: searchParam
        });
        componentEvent.fire();
	}
})