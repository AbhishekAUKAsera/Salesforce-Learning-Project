({
    handleLMSChanged : function(component, message, helper) {
        component.set('v.accountIDFromLMS', message.getParam('recordId'));
        component.set('v.recordData', message.getParam('recordData').value);
        component.set('v.recordSource', message.getParam('recordSource'));
    }
})