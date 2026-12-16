import { LightningElement, api } from 'lwc';

export default class MyComponent extends LightningElement 
{
    privateTitle;

    @api
    get Title()
    {
        return this.privateTitle;
    }
    set Title(value)
    {
        this.privateTitle = value.toUpperCase();
        this.setAttribute('title', 'this.privateTitle');
    }
}