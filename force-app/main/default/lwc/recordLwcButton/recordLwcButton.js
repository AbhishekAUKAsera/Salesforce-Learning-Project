import { LightningElement, api, wire} from 'lwc';
import {currentPageReference} from 'lightning/navigation'

export default class RecordLwcButton extends LightningElement {
    wireRecordId; //this will hold the current record id fetched from pagereference
    _recordId; //this will hold the current record id fetched from getter and setter

    @wire(currentPageReference)
    getStateParameters(currentPageReference){
        if(currentPageReference){
            this.wireRecordId = currentPageReference.state.recordId;
        }
    }

    @api set recordId(value){
        this._recordId = value;
    }

    get recordId(){
        return this._recordId;
    }

    connectedCallback() {
        console.log('First recordId in ConnectedCallback ', this._recordId);
        console.log('Second RecordId in ConnectedCallback ', this.wireRecordId);
        console.log('Third Record Id in ConnectedCallback ', this.recordId);
        console.log('Just Record ID.. ' + recordId);
    }
}