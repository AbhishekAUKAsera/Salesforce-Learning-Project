import { LightningElement, track, api} from 'lwc';

export default class HelloWorld extends LightningElement 
{
    @api firstName ='Amit';
    @api strTitle ='Welcome in Salesforce';
    @api showImage =false;
    @api imgUrl ='';
    
    @track greeting = 'Rudraksha'; //Track make the property reactive means when the value of property changes it will rerender the component.
    changeHandler(event)
    {
        this.greeting = event.target.value;
    }
}