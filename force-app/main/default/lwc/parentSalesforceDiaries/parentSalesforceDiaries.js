import { LightningElement } from 'lwc';

export default class ParentSalesforceDiaries extends LightningElement {
    fieldValue;
    handleChange(event) {
        this.fieldValue = event.target.value;
    }
}