import { LightningElement, wire } from 'lwc';
import { getPicklistValuesByRecordType } from 'lightning/uiObjectInfoApi';
import Account_Record from '@salesforce/schema/Account';

export default class WireGetPicklistValuesByRecordType extends LightningElement {

    treeModel;
    error;

    @wire(getPicklistValuesByRecordType, {objectApiName : Account_Record, 
        recordTypeId : '012000000000000AAA'})
        wiredValues({data, error}){
            if(data){
                console.log('Data with getPicklistValuesByRecordType ' + JSON.stringify(data));
                this.treeModel = this.buildTreeModel(data.picklistFieldValues)  
                this.error = undefined;
            }
            else{
                this.error = error;
                this.treeModel = undefined;
            }
        }

    buildTreeModel(picklistValues){
        const treeNodes = [];
        console.log('picklistValues ' + JSON.stringify(picklistValues));
        Object.keys(picklistValues).forEach((picklist) => {
            console.log('picklist ' + JSON.stringify(picklist));
            treeNodes.push({
                label: picklist,
                items : picklistValues[picklist].values.map((item) => ({
                    label : item.label,
                    name : item.value
                }))
            });     
        });
        console.log('treeNodes ' + JSON.stringify(treeNodes));
        return treeNodes;
    }
}