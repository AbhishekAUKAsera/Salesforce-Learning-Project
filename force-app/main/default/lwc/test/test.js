import { LightningElement, api } from 'lwc';
export default class Test extends LightningElement 
{
    @api recordId;
    @api objectApiName;

    constructor()
    {
        super();
        console.log('Record Id ', this.recordId);
        console.log('object Api Name ', this.objectApiName);
    }
}