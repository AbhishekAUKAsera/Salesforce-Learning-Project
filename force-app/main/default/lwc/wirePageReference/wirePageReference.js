import { LightningElement, wire} from 'lwc';
import {CurrentPageReference} from 'lightning/navigation';

export default class WirePageReference extends LightningElement {
    @wire(CurrentPageReference) pageRef;

    get CurrentPageReference(){
        return this.pageRef ? JSON.stringify(this.pageRef) : '';
    }
}