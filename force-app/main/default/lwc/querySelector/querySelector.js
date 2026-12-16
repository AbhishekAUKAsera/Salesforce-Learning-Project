import { LightningElement } from 'lwc';

export default class QuerySelector extends LightningElement {
    greeting='Abhi';

    handleClick(event){
        this.greeting = this.template.querySelector('lightning-input').value;
        window.alert(this.greeting);
    }
}