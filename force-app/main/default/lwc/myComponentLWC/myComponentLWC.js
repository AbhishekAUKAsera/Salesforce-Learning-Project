// myComponent.js
import { LightningElement, api } from 'lwc';
import MyModal from 'c/myModalDemo';
export default class MyComponent extends LightningElement {

    result;
    @api recordId;
    @api objectApiName;
    fields = ['AccountId', 'Name', 'AnnualRevenue', 'Industry', 'Rating', 'Phone', 'CustomerPriority__c'];

    async openAccountModal(){
        this.result = await MyModal.open({
            size: 'medium',
            description : 'Gets the Account data and creates Account Record'
        });

        console.log('RESULT ', this.result);
    }


}