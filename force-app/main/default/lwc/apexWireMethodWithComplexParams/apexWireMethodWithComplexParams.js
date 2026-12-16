// apexWireMethodWithComplexParams.js
import { LightningElement, wire } from 'lwc';
import checkApexTypes from '@salesforce/apex/ApexTypesController.checkApexTypes';

export default class ApexWireMethodWithComplexParams extends LightningElement {
    listItemValue = 0;
    numberValue = 50;
    stringValue = 'Some string';

    parameterObject = {
        someString: this.stringValue,
        someInteger: this.numberValue,
        someList: []
    };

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