import { LightningElement, api} from 'lwc';

export default class FlowToLwcWrapper extends LightningElement {
    @api inputValue;
    @api inputValueList;
    @api inputApexType;
    @api inputApexTypeList;

    get jsonInputValue() {
        return this.inputValue
            ? JSON.stringify(this.inputValue, null, 2)
            : '';
    }
    get jsonInputValueList() {
        return this.inputValueList
            ? JSON.stringify(this.inputValueList, null, 2)
            : '';
    }
    get jsonInputApexType() {
        return this.inputApexType
            ? JSON.stringify(this.inputApexType, null, 2)
            : '';
    }
    get jsonInputApexTypeList() {
        return this.inputApexTypeList
            ? JSON.stringify(this.inputApexTypeList, null, 2)
            : '';
    }
}