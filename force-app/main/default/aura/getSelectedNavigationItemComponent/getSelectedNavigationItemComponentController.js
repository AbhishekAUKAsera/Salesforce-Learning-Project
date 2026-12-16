({
    getSelectedNavigationItem : function(component, event, helper) {
        var navigationItemAPI = component.find("navigationItemAPI");
        navigationItemAPI.getSelectedNavigationItem().then(function(response) {
            window.alert(JSON.stringify(response));
        })
        .catch(function(error) {
            console.log(error);
        });
    }
})