import { LightningElement, track } from 'lwc';
import {getTermOptions, calculateMonthlyPayment } from 'c/mortgage';
import {showToast, showAlert} from 'c/utiljs';
import {showMessage} from 'c/utilTest';

export default class MiscSharedJavaScript extends LightningElement {
    @track principal = 2000000;
    @track term = 30;
    @track rate = 4;
    @track monthlyPayment = '';

    termOptions = getTermOptions();

    principalChange(event)
    {
        this.principal = event.target.value;
    }
    termChange(event)
    {
        this.term = parseInt(event.target.value, 10);
    }
    rateChange(event)
    {
        this.rate = event.target.value;
    }
    calculateMonthlyPayment()
    {
        this.monthlyPayment = calculateMonthlyPayment(this.principal, this.term, this.rate);
        this.dispatchEvent(showToast('success', 'dismissable', 'Success!!', 'Monthly Payment is ' + this.monthlyPayment));
        this.dispatchEvent(showToast('error', 'dismissable', 'Success!!', 'Monthly Payment is ' + this.monthlyPayment));
        showAlert();
        showMessage('I am in miscSharedJavaScript JS file. and I am the method of Util Test');
    }

}