import { LightningElement, track} from 'lwc';

export default class GrandParentGlobalSolutions extends LightningElement {
    @track messageFromChild;

    handleButtonClick(event){
        this.messageFromChild = event.detail;
        window.alert('Message FROM Child ' + this.messageFromChild);
    }
}