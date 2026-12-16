({
    addToBrowserTitleQueue : function(component, event, helper) {
        var workspaceAPI = component.find("workspace");
        workspaceAPI.addToBrowserTitleQueue({
            title: "New Browser Title"
        })
        .then(function(result){
            console.log(result);
        })
        .catch(function(error) {
            console.log(error);
        });
    }
})