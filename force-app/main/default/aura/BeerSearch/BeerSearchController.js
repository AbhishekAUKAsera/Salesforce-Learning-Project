({
	doSearch : function(component, event, helper) {
        console.log('doSearch method called from BeerSearchController');
        //step1: get the event in the controller..
        var componentEvent = component.getEvent('BeerEvent');//name of Aura:RegisterEvent from BeerSearch.cmp.
        var searchParam = component.find('SearchInput').get('v.value');
        componentEvent.setParams({  //Setting the Value of SearchEvent Attribute from BeerSearch component Lightning input..
            SearchText: searchParam
        });
        componentEvent.fire();
	}
    /*
    Contains one lightning:input of type="search" with aura:id="SearchInput".
Registers a component event: <aura:registerEvent name="BeerEvent" type="c:SearchEvent"/> — this event carries a single attribute SearchText (String), defined in SearchEvent.evt.
On click (onclick="{!c.doSearch}"), its controller BeerSearchController.js:
Reads the typed value: component.find('SearchInput').get('v.value')
Sets it on the event: SearchText: searchParam
Fires it: componentEvent.fire()
It does not call Apex directly and does not talk to BeerListComponent — it only sends the event upward to its parent.
    */
})