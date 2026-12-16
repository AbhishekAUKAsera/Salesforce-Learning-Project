import { LightningElement } from 'lwc';

export default class FieldValueCreateExample extends LightningElement 
{
    myValue = 'Abhishek Kasera'
    overrideValue(event)
    {
        this.myValue='Ishu Kasera';
    }
}