import { LightningElement, track} from 'lwc';
import getContactList from '@salesforce/apex/ContactController1.getContactList';

export default class ApexImperativeMethod extends LightningElement 
{
    @track contacts;
    @track error;

    handleLoad()
    {
        getContactList()
            .then(result => {
                this.contacts = result;
                console.log('this.contacts ', result);
                console.log('this.contacts ' + JSON.stringify(result));
            })
            .catch(error => {
                this.error = error;
                console.log('this.error ', error);
            });
    }

}