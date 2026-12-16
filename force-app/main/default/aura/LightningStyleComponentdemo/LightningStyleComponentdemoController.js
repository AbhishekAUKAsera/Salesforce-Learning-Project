({
    handleShowActiveSectionName : function(component, event, helper) {
        alert(component.find('accordion').get('v.activeSectionName'))
    },
    OpenSectionSecond : function(component, event, helper) {
        component.find("accordion").set('v.activeSectionName', 'Second Section');
    },
    navigateToCustomPage1: function (cmp, event) {
        event.preventDefault();
        //your custom navigation here
    },
    navigateToCustomPage2: function (cmp, event) {
        event.preventDefault();
        //your custom navigation here
    },
    handleClick : function (cmp, event, helper) {
        alert("You clicked: " + event.getSource().get("v.label"));
        alert('Your button Title: ' + event.getSource().get('v.title'));
    },
    handleInputChange : function(component, event) {
        let val = component.get("v.textvalue");
        component.set("v.textvalue", 'Hut bhose dk');
    }
})