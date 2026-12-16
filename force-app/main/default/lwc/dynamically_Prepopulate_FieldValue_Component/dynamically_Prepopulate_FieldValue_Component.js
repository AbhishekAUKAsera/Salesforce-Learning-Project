import { LightningElement, api } from 'lwc';

export default class Dynamically_Prepopulate_FieldValue_Component extends LightningElement 
{
    myValue = 'MY ACCOUNT NAME';

    overrideValue(event)
    {
        this.myValue = 'Value from overrideValue Method ';
    }
}