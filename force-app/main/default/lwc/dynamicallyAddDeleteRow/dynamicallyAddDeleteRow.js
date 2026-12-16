import { LightningElement, track} from 'lwc';
import { NavigationMixin } from 'lightning/navigation';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class DynamicallyAddDeleteRow extends NavigationMixin(LightningElement) {

    keyIndex = 0;
    @track itemList = [
        {
            id : 0
        }
    ];

    addRow(event) {
        ++this.keyIndex;
        console.log('Access Key in addRow ' + event.target.accessKey);
        console.log('KEY INDEX after ++ ' + this.keyIndex);
        var newItem = [{ id: this.keyIndex }];
        console.log('NEW ITEM ' + JSON.stringify(newItem));
        this.itemList = this.itemList.concat(newItem);
        console.log('ITEM LIST IN ADD ROW METHOD ' + JSON.stringify(this.itemList));
    }

    removeRow(event) {
        console.log('Access Key in removeRow ' + event.target.accessKey);
        if (this.itemList.length >= 2) {
            this.itemList = this.itemList.filter(function (element) {
                console.log('ELEMENT ' + JSON.stringify(element));
                return parseInt(element.id) !== parseInt(event.target.accessKey);
            });
        }
    }

    handleSubmit() {
        var isVal = true;
        this.template.querySelectorAll('lightning-input-field').forEach(element => {
            isVal = isVal && element.reportValidity();
        });
        if (isVal) {
            this.template.querySelectorAll('lightning-record-edit-form').forEach(element => {
                element.submit();
            });
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Success',
                    message: 'Contacts successfully created',
                    variant: 'success',
                }),
            );
            // Navigate to the Account home page
            this[NavigationMixin.Navigate]({
                type: 'standard__objectPage',
                attributes: {
                    objectApiName: 'Contact',
                    actionName: 'home',
                },
            });
        } else {
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Error creating record',
                    message: 'Please enter all the required fields',
                    variant: 'error',
                }),
            );
        }
    }
}