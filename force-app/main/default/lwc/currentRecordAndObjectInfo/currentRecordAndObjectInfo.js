import { LightningElement, api} from 'lwc';
import USER_ID from '@salesforce/user/Id';
export default class CurrentRecordAndObjectInfo extends LightningElement {
    //below these 2 are keywords never create variables with this..
    @api recordId;
    @api objectApiName;
    userId = USER_ID;
}