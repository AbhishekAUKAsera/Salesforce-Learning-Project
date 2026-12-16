import { LightningElement, track} from 'lwc';

export default class LwcSeries extends LightningElement {
    @track showButton = false;

    getName(event){
        console.log('Name', event.target.value);
        this.showButton = true;
    }

    connectedCallback(){
        console.log('Connected Aa Gaya hai');
    }

    renderedCallback(){
        console.log('Rendered Aa Gaya hai');
    }
}