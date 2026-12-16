import { LightningElement, api } from 'lwc';
import { FlowAttributeChangeEvent } from 'lightning/flowSupport';
import getFlowInputs from '@salesforce/apex/flowController.getFlowInputs'

export default class WrapperToFlow extends LightningElement {

    @api inputValue;
    @api inputValueList;
    @api inputApexType;
    @api inputApexTypeList;

    handleSobject(){
        getFlowInputs().then(result => {
            this.inputValue = result.record;
            this.inputValueList = result.recordList;
            this.inputApexType = result.wrapperInput;
            this.inputApexTypeList = result.wrapperInputList;
            this.dispatchEvent(new FlowAttributeChangeEvent('inputValue', this.inputValue));
            this.dispatchEvent(new FlowAttributeChangeEvent('inputValueList', this.inputValueList));
            this.dispatchEvent(new FlowAttributeChangeEvent('inputApexType', this.inputApexType));
            this.dispatchEvent(new FlowAttributeChangeEvent('inputApexTypeList', this.inputApexTypeList));
        }).catch(error => {
            console.log('error occured', error);
        })
    }
}