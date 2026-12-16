import { LightningElement, track} from 'lwc';

export default class LwcElseIfComponent extends LightningElement {
    @track expression1 = false;
    @track expression2 = true;
}