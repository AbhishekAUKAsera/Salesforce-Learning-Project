({
    focusNavigationItem : function(component, event, helper) {
        var navigationItemAPI = component.find("navigationItemAPI");
        navigationItemAPI.focusNavigationItem().then(function(response) {
            console.log('RESPONSE IS ' + response);
        })
        .catch(function(error) {
            console.log('ERROR IN CATCH BLOCK IS ' + error);
        });
    }
})