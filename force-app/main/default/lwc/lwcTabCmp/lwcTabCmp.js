import { LightningElement } from 'lwc';

export default class LwcTabCmp extends LightningElement 
{
    strRecordId;
    arrayFields = ['Name', 'Type', 'Phone', 'AccountNumber', 'Website'];
}