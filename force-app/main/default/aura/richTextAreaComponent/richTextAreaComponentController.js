({
	doInit : function(component, event, helper) {
        component.set('v.Validate', function(){
            var userInput = component.get('v.value');
            if(userInput){
                //If Component is Valid..
                return {isValid : true};
            }else if(!userInput && component.get('v.required')){
                //If the Component is Invalid..
                return {isValid:false, errorMessage : 'A value is Required for this field.'};
            }else{
                return {isValid : true};
            }
        });
	}
})