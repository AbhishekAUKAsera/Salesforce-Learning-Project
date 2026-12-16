import { LightningElement, track} from 'lwc';

export default class CustomEventParent extends LightningElement {

    @track response;

    handleResponse(event){
        this.response = event.detail;
        console.log('EVENT=> ' + JSON.stringify(this.response));
    }
}