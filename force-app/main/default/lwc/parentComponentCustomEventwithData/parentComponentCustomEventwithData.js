import { LightningElement } from 'lwc';

export default class ParentComponentCustomEventwithData extends LightningElement {
    endValue = 0;
    count = 1;
    msg = 'Default Message';
    handleEventChange(event) {
        this.endValue = event.detail.endValue;
        this.msg = event.detail.msg;
        if(this.count < this.endValue)
        this.count = this.count + 1;
    }
}