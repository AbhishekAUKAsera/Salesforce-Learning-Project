import { LightningElement, wire } from 'lwc';
import getUnclosedCases from '@salesforce/apex/CloseCaseController.getUnclosedCases';
import closeSelectedCases from '@salesforce/apex/CloseCaseController.closeSelectedCases';

export default class ClosedCases extends LightningElement 
{
    _errors;
    _cases;

    @wire(getUnclosedCases)
    wiredData({ error, data }) {
        if (data) {
            console.log('Data \n ', data);
            console.log('JSON.stringify(data) \n ', JSON.stringify(data));
            console.log('JSON.parse( JSON.stringify(data) )\n ', JSON.parse( JSON.stringify(data) ));
            this._cases = JSON.parse( JSON.stringify(data) );
            console.log('this._cases ' + JSON.stringify(this._cases));
        } else if (error) {
            console.error('Error:', error);
        }
    }

    handleClick = event =>{
        event.preventDefault();
        
        closeSelectedCases({ 
            caseString : JSON.stringify(this._cases) 
        })
        .then(result => {
            console.log('Result \n ', result);
            window.location.reload();
        })
        .catch(error => {
            console.error('Error: \n ', error);
        });
    }

    handleCheckbox = event =>{
        // data- => dataset.id
        // dataset.recordIdCase
        event.preventDefault();
        let name = event.target.name; // isSelected
        console.log('name ' + JSON.stringify(name));
        let checked = event.target.checked;
        console.log('checked/Unchecked ' + JSON.stringify(checked));
        let index = event.target.dataset.recordId;
        console.log('index ' + JSON.stringify(index));
        
        let caseWrapper = this._cases[index];
        //CaseWrapper{"caseRecord":{"Id":"500dM000033g4NZQAY","CaseNumber":"00001125","Subject":"Email to Case email routing","Status":"New"},"isSelected":false}
        console.log('CaseWrapper' + JSON.stringify(caseWrapper));

        this._cases[index][name] = checked;
        console.log('this._cases[index][name] = checked ' + JSON.stringify(this._cases[index][name]));
        console.log('this._cases ' + JSON.stringify(this._cases));

        // [{},{}]
        // let caseWrapper = [index]
        // caseWrapper.[name] = checked

        // object1
        // object2 = object1
        // object.prop1 ='some value'
        // log object.prop1 = some value'
    }
}