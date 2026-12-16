import { LightningElement, api} from 'lwc';

export default class ChildExample extends LightningElement {
    
    upperCaseItemName = 'default Value';
    @api firstName;

    @api
    get itemName(){
        return this.upperCaseItemName;
    }

    set itemName(value){
        this.upperCaseItemName = value.toUpperCase(); 
    }
}