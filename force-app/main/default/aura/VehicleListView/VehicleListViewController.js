({
    getBook : function(component, event, helper) {
        var action = component.get('c.getBookList');
        action.setCallback(this, function(a) {
            component.set("v.Books", a.getReturnValue());//set data in the page variable
        });
        $A.enqueueAction(action);

    }
})