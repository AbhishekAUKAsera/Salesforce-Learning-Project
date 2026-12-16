({
    childComponentEvent : function(cmp, event,helper) {
        var cmpEvent = cmp.getEvent('sampleCompEvent');
        //Set event attribute value
        cmpEvent.setParams({"message" : "Welcome "}); 
        cmpEvent.fire();
    }
})