import { LightningElement, track } from 'lwc';
import LightningAlert from 'lightning/alert';

export default class AuBankComponent extends LightningElement {
    @track value = 'RTO';
    @track selectedLabel

    get options() {
        return [
            { label: 'RO', value: 'RO' },
            { label: 'COM', value: 'COM' },
            { label: 'RTO', value: 'RTO' },
        ];
    }
    handleChange(event){
        this.value = event.target.value;
        this.selectedLabel = 'Enter ' + this.value + ' name';
        console.log('this.value ' + JSON.stringify(this.value));
        console.log('this.selectedLabel ' + JSON.stringify(this.selectedLabel));
    }
    async handleButtonClick() {
        await LightningAlert.open({
            message: 'This is the test alert message',
            theme: 'error',
            label: 'Error!'
        });
    }
}