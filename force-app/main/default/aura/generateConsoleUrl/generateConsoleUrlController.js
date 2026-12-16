({
    generateConsoleUrl : function(component, event, helper) {
        var workspaceAPI = cmp.find("workspaceAPI");
        workspaceAPI.generateConsoleURL({
            "pageReferences": [
                {
                    "type": "standard__recordPage",
                    "attributes": {
                        "objectApiName": "Account",
                        "actionName": "view",
                        "recordId": "0015g00000VfOa8AAF"
                    },
                    "state": {}
                },
                {
                    "type": "standard__recordPage",
                    "attributes": {
                        "objectApiName": "Account",
                        "actionName": "view",
                        "recordId": "0015g00000jC6UFAA0"
                    },
                    "state": {}
                },
                {
                    "type": "standard__recordPage",
                    "attributes": {
                        "objectApiName": "Account",
                        "actionName": "view",
                        "recordId": "0015g00000evIxcAAE"
                    },
                    "state": {}
                }
            ]
        }).then(function(url) {
            console.log(url);
        })
        .catch(function(error) {
            console.log(error);
        });
    }
})