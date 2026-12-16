import { LightningElement } from 'lwc';

export default class QueryDomWithoutQuerySelector extends LightningElement {

    connectedCallback(){
        setTimeout( () => {
            this.refs.mainDiv.classlist.remove('slds-hide');
        }, 1500);
    }
}