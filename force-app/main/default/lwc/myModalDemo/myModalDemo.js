import { LightningElement } from 'lwc';

export default class MyModalDemo extends LightningElement {

    createAccount(){
        this.template.querySelector('lightning-record-edit-form').submit();
    }

    handleSuccess(event){
        const createdRecord = event.detail.id;
        console.log('onsuccess: ', createdRecord);
        this.close(createdRecord);
    }
}