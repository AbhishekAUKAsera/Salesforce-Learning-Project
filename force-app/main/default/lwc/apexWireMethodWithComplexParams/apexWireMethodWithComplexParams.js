// apexWireMethodWithComplexParams.js
import { LightningElement, wire } from 'lwc';
import checkApexTypes from '@salesforce/apex/ApexTypesController.checkApexTypes';

export default class ApexWireMethodWithComplexParams extends LightningElement {
    /*
    Page loads: stringValue='Some string', numberValue=50, listItemValue=0 → @wire fires with {someString:'Some string', someInteger:50, someList:[]} → screen shows: You entered "Some string" as String, and "50" as Integer value. The list contained 0 items.
User sets List items = 3 → handleListItemChange builds 3 inner objects and assigns a new parameterObject → @wire re-fires → response updates to "...The list contained 3 items."
    */
    listItemValue = 0;
    numberValue = 50;
    stringValue = 'Some string';

    parameterObject = {
        someString: this.stringValue,
        someInteger: this.numberValue,
        someList: []
    };

    /*
    @wire(checkApexTypes, { wrapper: '$parameterObject' }) — the $ makes it reactive: whenever parameterObject gets a new value, checkApexTypes is called again automatically and apexResponse.data/error is updated.
    That is why the handlers in JS create a new object with spread ({...this.parameterObject, someString: ...}) instead of mutating the existing one — otherwise @wire will not detect the change and won't re-call Apex.
    Three handlers, one per input in the HTML:
    handleStringChange → sets someString
    handleNumberChange → parseInt(...) → sets someInteger (JS numbers must arrive as Apex Integer)
    handleListItemChange → builds someList with N items, each { someInnerString, someInnerInteger }
    HTML shows the result: <template if:true={apexResponse.data}><p>{apexResponse.data}</p></template> (error display is commented out in this version).
    */
    @wire(checkApexTypes, { wrapper: '$parameterObject' })
    apexResponse;

    handleStringChange(event) {
        this.parameterObject = {
            ...this.parameterObject,
            someString: (this.stringValue = event.target.value)
        };
        console.log('PARAMETER OBJECT AFTER String CHANGE' + JSON.stringify(this.parameterObject));
    }

    handleNumberChange(event) {
        this.parameterObject = {
            ...this.parameterObject,
            someInteger: (this.numberValue = parseInt(event.target.value, 10))
        };
        console.log('PARAMETER OBJECT AFTER Number CHANGE' + JSON.stringify(this.parameterObject));
    }

    handleListItemChange(event) {
        const someList = [];
        for (let i = 0; i < event.target.value; i++) {
            someList.push({
                someInnerString: this.stringValue,
                someInnerInteger: this.numberValue
            });
        }
        this.parameterObject = {
            ...this.parameterObject,
            someList
        };
        console.log('PARAMETER OBJECT AFTER LIST CHANGE' + JSON.stringify(this.parameterObject));
    }
}