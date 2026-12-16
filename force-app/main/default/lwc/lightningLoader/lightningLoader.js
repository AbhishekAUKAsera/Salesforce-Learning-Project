import { LightningElement, api } from 'lwc';

export default class LightningLoader extends LightningElement {
    @api spinnerText = '';
    @api size = 'medium'; //small, medium and large..
    @api variant = 'base' //base, brand, inverse
    
    get helpText(){
        return this.spinnerText? this.spinnerText : 'Loading Spinner';
    }

    get className(){
        return `loader ${this.variant === 'inverse' ? 'inverse': ''}`
        //that means loader will always there but if there is inverse variant then inverse and loader 
        //appear together..
    }


}