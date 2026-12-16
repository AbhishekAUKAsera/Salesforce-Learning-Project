import { LightningElement } from 'lwc';
import hasAccessUI from '@salesforce/customPermission/myFirstCustomPermission';
export default class PermissionSetUi extends LightningElement {
    get isUIAccessible(){
        return hasAccessUI;
    }
}