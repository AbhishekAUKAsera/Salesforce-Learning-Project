import { LightningElement } from 'lwc';

export default class ChildLife extends LightningElement {

     //child component throw the errorhandled in error callback of parent
    connectedCallback(){
        throw new Error('Error Occured ! ! at child life Component');
    }
}