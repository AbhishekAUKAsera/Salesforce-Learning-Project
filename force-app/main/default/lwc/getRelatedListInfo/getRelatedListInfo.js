import { LightningElement, wire } from "lwc";
import { getRelatedListInfo } from "lightning/uiRelatedListApi";
import ACCOUNT_OBJECT from "@salesforce/schema/Account";

export default class GetRelatedListInfo extends LightningElement {
    
    displayColumns;
    error;
    @wire(getRelatedListInfo, {
        parentObjectApiName : ACCOUNT_OBJECT.objectApiName,
        relatedListId : 'Contacts'
    })
    const({error, data}){
        if(data){
            console.log('DATA ' + JSON.stringify(data));
            this.displayColumns = data.displayColumns;
            this.error = undefined;
        }
        else if(error){
            this.error = error;
            this.displayColumns = undefined;
        }
    }
}