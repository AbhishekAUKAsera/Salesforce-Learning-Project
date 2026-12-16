import { LightningElement, track} from 'lwc';

export default class GrandParentBubbleComposedDemo extends LightningElement {

    @track messageFromChild;


    handleButtonClick(event){


        this.messageFromChild = event.detail;


    }
}