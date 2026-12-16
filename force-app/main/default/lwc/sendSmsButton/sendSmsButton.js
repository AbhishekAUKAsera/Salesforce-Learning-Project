import { LightningElement, track } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import sendSms from '@salesforce/apex/TwilioSmsController.sendSms';

export default class SendSmsButton extends LightningElement {
    @track toNumber = '';
    @track message = '';
    @track isSending = false;
    @track statusMessage = '';
    @track statusType = ''; // 'success' | 'error'

    get buttonLabel() {
        return this.isSending ? 'Sending...' : 'Send SMS';
    }

    get statusClass() {
        const base = 'slds-m-top_medium slds-text-align_center slds-p-around_x-small';
        if (this.statusType === 'success') {
            return `${base} slds-text-color_success`;
        }
        if (this.statusType === 'error') {
            return `${base} slds-text-color_error`;
        }
        return base;
    }

    handleNumberChange(event) {
        this.toNumber = event.target.value;
    }

    handleMessageChange(event) {
        this.message = event.target.value;
    }

    validateInputs() {
        const inputs = this.template.querySelectorAll('lightning-input, lightning-textarea');
        let valid = true;
        inputs.forEach((input) => {
            if (!input.checkValidity()) {
                input.reportValidity();
                valid = false;
            }
        });
        if (!this.toNumber || !this.message) {
            valid = false;
        }
        // Basic E.164 check: starts with + followed by 8-15 digits
        const e164 = /^\+[1-9]\d{7,14}$/;
        if (!e164.test(this.toNumber)) {
            this.showToast('Invalid Number', 'Phone number must be in E.164 format (e.g. +14155551234).', 'error');
            valid = false;
        }
        return valid;
    }

    async handleSendSms() {
        this.statusMessage = '';
        this.statusType = '';

        if (!this.validateInputs()) {
            return;
        }

        this.isSending = true;
        try {
            const result = await sendSms({
                toNumber: this.toNumber,
                messageBody: this.message
            });
            this.statusType = 'success';
            this.statusMessage = `SMS sent successfully. SID: ${result}`;
            this.showToast('Success', 'SMS sent successfully.', 'success');
            this.message = '';
        } catch (error) {
            const msg = (error && error.body && error.body.message) || 'Unknown error';
            this.statusType = 'error';
            this.statusMessage = `Failed to send SMS: ${msg}`;
            this.showToast('Error', msg, 'error');
        } finally {
            this.isSending = false;
        }
    }

    showToast(title, message, variant) {
        this.dispatchEvent(
            new ShowToastEvent({ title, message, variant })
        );
    }
}