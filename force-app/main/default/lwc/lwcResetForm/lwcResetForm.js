import { LightningElement, api } from 'lwc';

export default class LwcResetForm extends LightningElement 
{
    @api recordId;
    @api objectApiName='Contact'; 
    @api disabledButton;
    disabledButton=true;
 
    resetFormAction(event) {
        const lwcInputFields = this.template.querySelectorAll(
            'lightning-input-field'
        );
        if (lwcInputFields) {
            lwcInputFields.forEach(field => {
                field.reset();
            });
        }
     }
}