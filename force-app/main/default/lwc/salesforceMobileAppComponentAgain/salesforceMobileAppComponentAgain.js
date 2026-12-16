import { LightningElement, track } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import sendNotification from '@salesforce/apex/SendCustomNotification.sendNotification';

export default class SalesforceMobileAppComponentAgain extends LightningElement {

    @track error;
    SendMessage(){
        sendNotification()
        .then(result => {
            const eventagain = new ShowToastEvent({
                title: 'Notification USING APEX CLASS',
                message:'Notification USING APEX CLASS',
            });
            this.dispatchEvent(eventagain);
        })
        .catch(error => {
            this.error = error;
        });

    }
}