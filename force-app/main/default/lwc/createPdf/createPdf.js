import { LightningElement, api } from 'lwc';
import generatePdfMethod from '@salesforce/apex/generatePdf.generatePdfMethod';

export default class CreatePdf extends LightningElement 
{
    @api recordId;
    @api invoke()
    {
        generatePdfMethod({idAccount: this.recordId})
         .then(result =>{
            console.log('RESULT ', JSON.stringify(result));
         })
         .catch(error => {
            console.log('ERROR ', JSON.stringify(error));
         })
    }
}