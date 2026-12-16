import { LightningElement, api} from 'lwc';

export default class ChildBoo extends LightningElement {
    upperCaseItemName = 'default Value';

    @api
    get itemName(){
        return this.upperCaseItemName;
    }

    set itemName(value){
        this.upperCaseItemName = value.toUpperCase(); 
    }
}