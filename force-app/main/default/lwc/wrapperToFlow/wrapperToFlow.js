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
/*
End-to-end sequence (how they work together)
A Flow screen adds the wrapperToFlow LWC component.
The Flow designer wires the component's properties (e.g., inputApexType, inputApexTypeList) to screen inputs.
User clicks the “Pass Object Data” button in the Flow screen.
The LWC's handleSobject() runs, which:
Calls flowController.getFlowInputs() (Apex @static method).
The Apex method builds an outputWrapper containing:
A sample Account record & list
A new apexInput object (stringValue = 'test')
An apexInputList wrapping that apexInput
Returns the wrapper to the LWC.
The LWC maps the returned values to its @api properties:
this.inputApexType = result.wrapperInput → single apexInput
this.inputApexTypeList = result.wrapperInputList → apexInputList
The LWC dispatches FlowAttributeChangeEvent events, notifying the Flow screen that new values are available.
Flow screen receives the events and can display/update the wired inputs accordingly.
*/