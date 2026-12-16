({
	doClick : function(component, event, helper) {
		alert(component.isValid());
        alert(component.getName());
       // alert(component.get('v.whom')); //get method is used to fetch the attribute value in controller/js.
       // alert(component.get('v.Age'));
        alert(component.get('v.ColourList'));
        component.set('v.whom', 'Assigning the Value of attribute using Component.set() method..');
        alert(component.get('v.whom'));
        var ageComp = component.find('testInput'); //Fetching the Aura:id component value using find().
        alert(ageComp.get('v.value'));
        ageComp.set('v.value', 6966);
	}
})