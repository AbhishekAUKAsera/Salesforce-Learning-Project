import { LightningElement, track} from 'lwc';

export default class ParentBubbleComposedDemo extends LightningElement {

    @track messageFromChild;


    handleButtonClick(event){


        this.messageFromChild = event.detail;


    }
}