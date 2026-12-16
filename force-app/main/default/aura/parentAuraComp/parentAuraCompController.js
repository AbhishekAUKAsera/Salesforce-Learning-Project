({
    callChildMethod : function(component, event, helper) {
        var findChildComp = component.find('childLwcCompId');

        findChildComp.lwcCompMethodDescription('Hi i am Aura component Message');
    }
})