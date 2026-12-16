import { LightningElement, track } from 'lwc';

export default class AccountListEdit extends LightningElement 
{
    @track box = 'box-border';

    addCSS(){
        this.box = 'box-border box-color';
    }
    removeCSS() {
        this.box = 'box-border';
    }
}