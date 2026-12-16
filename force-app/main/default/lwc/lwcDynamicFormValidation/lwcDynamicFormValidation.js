import { LightningElement } from 'lwc';

export default class LwcDynamicFormValidation extends LightningElement 
{
    validateAction(event){
        let fieldErrorMsg="Please Enter the";
        this.template.querySelectorAll("lightning-input").forEach(item => {
            console.log('ITEM ' + JSON.stringify(item));
            let fieldValue=item.value;
            console.log('fieldValue ' + fieldValue);
            let fieldLabel=item.label;  
            console.log('fieldLabel ' + fieldLabel);          
            if(!fieldValue){
                item.setCustomValidity(fieldErrorMsg+' '+fieldLabel);
            }
			else{
                item.setCustomValidity("");
            }
            item.reportValidity();
		});
    }
}