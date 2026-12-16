import { LightningElement } from 'lwc';
import getContactDetails from '@salesforce/apex/contactPromiseController.getContactDetails';

const CONTACTS_IDS = [
     '003J100000CfPGhIAN',
     '003J100000CrDK8IAN',
     '0035g00000ddhT1AAI'
]

export default class AggregatePromises extends LightningElement 
{
    connectedCallback(){
        const apexPromises = CONTACTS_IDS.map(contactId => getContactDetails({
            recordId : contactId
        }));
        console.log('apexPromises ' + JSON.stringify(apexPromises));
        
        this.resolveApexPromises(apexPromises);
    }

    resolveApexPromises(apexPromises){
        Promise.all(apexPromises)
        .then((result) =>{
            console.log('result ' + JSON.stringify(result));
        })
        .catch((error) => {
            console.log(error);
        })
        .finally(() => {
            console.log('Finally');
        })
    }
}