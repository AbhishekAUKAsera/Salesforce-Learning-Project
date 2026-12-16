import { LightningElement, api} from 'lwc';

export default class ChildComponent extends LightningElement {
    @api itemName = 'child Salesforce Noob';

    @api handleChangeValue(){
        this.itemName = 'The Copyblogger blog is a part of the Copyblogger company\'s website focused on providing learning resources and services related to content marketing.';
    }
}