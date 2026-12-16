import { LightningElement } from 'lwc';

export default class Form extends LightningElement 
{
    myValue = 'Default value of my Value';
    
    handleChange(event)
    {
        this.myValue = event.target.value;
        console.log('value in input text field ..: ' + this.myValue);
    } 
}