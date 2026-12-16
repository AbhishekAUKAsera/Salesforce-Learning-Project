({
    onPageReferenceChange: function(component, event, helper) {
        var pageRef = component.get("v.pageReference");
        // access url parameters by accessing page reference state object
        // ?name={!name} becomes c__name
        var name = pageRef.state.c__name;
        //
    }
})