import { LightningElement } from 'lwc';

export default class LdsEditVIewForm extends LightningElement {

    strCaseId;

    // This is called once the Case is created successfully.
    handleSuccess(event){
        this.strCaseId = event.detail.id;
        console.log('strCaseId', strCaseId);
    }
}