import { LightningElement, wire } from 'lwc';
import { getRelatedListInfoBatch } from "lightning/uiRelatedListApi";
import ACCOUNT_OBJECT from "@salesforce/schema/Account";

export default class GetRelatedListInfoBatch extends LightningElement {
    error;
    results;

    @wire(getRelatedListInfoBatch, {
        parentObjectApiName : ACCOUNT_OBJECT.objectApiName,
        relatedListNames : ['Contacts', 'Opportunities', 'Cases']
    })
    const({error, data}){
        if(data){
            this.results = data.results;
            console.log(' this.results' + JSON.stringify(this.results))
            this.error = undefined;
        }
        else if(error){
            this.error = error;
            this.data = undefined;
        }
    }
}