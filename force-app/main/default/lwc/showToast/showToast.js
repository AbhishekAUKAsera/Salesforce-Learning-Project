import { LightningElement } from 'lwc';
import {ShowToastEvent} from 'lightning/platformShowToastEvent';
import {NavigationMixin} from 'lightning/navigation';

export default class ShowToast extends NavigationMixin(LightningElement) 
{
    showToast()
    {
        const event = new ShowToastEvent({
            title : 'TITLE',
            message : 'MESSAGE',
        });
        this.dispatchEvent(event);

        const event1 = new ShowToastEvent({
            title : 'GET HELP',
            variant : 'warning',
            message : 'Salesforc edocumentation is available in the app click on the upper right corner',
            mode : 'sticky',
        });
        this.dispatchEvent(event1);
    }

    handleButtonClick()
    {
        const event = new ShowToastEvent({
            title : 'Success',
            message : 'Record {0} created see it {1}',
            messageData : [
                'SALESFORCE',
                {
                    url : 'https://www.salesforce.com',
                    label : 'here',

                },
            ],
        });
        this.dispatchEvent(event);
    }

    handleRecordClick()
    {
        this[NavigationMixin.GenerateUrl]({
            type: 'standard__recordPage',
            attributes : {
                recordId : '0065g00000DyzQtAAJ',
                actionName : 'view',
            },
        }).then((url) => {
            const event = new ShowToastEvent({
                title : 'Success!',
                message : 'Record {0} Created! See it {1}',
                messageData : [
                    'Salesforce',
                    {
                        url,
                        label : 'here',
                    },
                ],
            });
            this.dispatchEvent(event);
        });
    }
}