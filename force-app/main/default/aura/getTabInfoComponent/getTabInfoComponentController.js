({
    getOpenedTabInfo : function(component, event, helper) {
        var workspaceAPI = component.find("workspace");
        workspaceAPI.openTab({
            url: '/lightning/r/Account/0015g00000VfPqNAAV/view',
            focus: true
        }).then(function(response) {
            workspaceAPI.getTabInfo({
                tabId: response
            }).then(function(response) {
                console.log('Response in TabId ' + JSON.stringify(response));
            });
        })
        .catch(function(error) {
            console.log(error);
        });
    }
})