// ContactGrabber.js
import { LightningElement, wire, api} from 'lwc';
import { getAccountDetails } from '@salesforce/apex/ContactGrabber.getAccountDetails';

export default class ContactGrabber extends LightningElement {

    @api recordId; // pass the Account Id from the parent component or URL

    imageUrl = '';

    @wire(getAccountDetails, { acctId: '$recordId' })
    wiredAccountDetails({ error, data }) {
        if (data) {
            console.log('Account Details:', JSON.stringify(data));
            this.imageUrl = data.ImageBase64;//// data.ImageBase64 already contains the full "data:image/jpeg;base64,..." string
            console.log('Image URL:', this.imageUrl);
        }else if (error) {
            console.error('Error fetching account details:', error);
        }
    }
}