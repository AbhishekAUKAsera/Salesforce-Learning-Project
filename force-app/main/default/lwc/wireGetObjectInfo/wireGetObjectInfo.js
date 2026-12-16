import { LightningElement, wire} from 'lwc';
import { getObjectInfo } from 'lightning/uiObjectInfoApi';

export default class WireGetObjectInfo extends LightningElement {

    objectApiName;

    @wire(getObjectInfo, {objectApiName : '$objectApiName'})
    objectInfo

    handleBtnClick(){
        this.objectApiName = this.template.querySelector('lightning-input').value;
        console.log('ObjectApiName ' + JSON.stringify(this.objectApiName));
        console.log('objectInfo.data ' + JSON.stringify(this.objectInfo.data));     
    }

    get objectInfoStr(){
        return this.objectInfo ? JSON.stringify(this.objectInfo.data, null, 2): '';
    }


}