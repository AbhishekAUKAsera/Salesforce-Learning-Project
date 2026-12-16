import { LightningElement } from 'lwc';
import { NavigationMixin } from 'lightning/navigation';
import generateOTP from '@salesforce/apex/GenerateOTP.generateOTP';

export default class PankajSirComponent extends NavigationMixin(LightningElement) 
{
    customerName;
    customerNumber;
    oneTimePassword;

    handleClick(){
        generateOTP().then(result => {
            this.oneTimePassword = result;
            this[NavigationMixin.Navigate]({
                type: "standard__component",
                attributes: {
                    componentName: "c__pankajSirComponent2"
                },
                state: {
                    c__item: this.oneTimePassword
                }
            });
            console.log(result);  
               
        })
        .catch(error => {
            console.log(error)
        }); 

    }
}