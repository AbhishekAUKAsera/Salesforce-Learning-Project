import { LightningElement } from 'lwc';
import { NavigationMixin } from  'lightning/navigation';
export default class SourcingLwcUrlAddressable extends NavigationMixin(LightningElement){
    Name;
    Email;

    handleNameChange(event){
        this.Name = event.detail.value;
    }
    handleEmailChange(event){
        this.Email = event.detail.value;
    }

    navigateToTargetLwc(event){
        //Pass in Page Reference
        this[NavigationMixin.Navigate]({
            type: 'standard__component',
            attributes: {
                componentName : 'c__targetingLwcUrlAddressable',
            },
            state : {
                c__name : this.Name,
                c__email : this.Email,
            }
        });
    }
}