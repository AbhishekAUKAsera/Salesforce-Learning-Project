import { LightningElement, track, wire} from 'lwc';
import getFieldSetFieldsByFieldSetName from '@salesforce/apex/SearchExternalAccounts_Ctrl.getFieldSetFieldsByFieldSetName';
import CustomLookup_Loading from '@salesforce/label/c.CustomLookup_Loading';
import Product_Name_Search_Form from '@salesforce/label/c.Product_Name_Search_Form'; //Product Name
import ProductNameSearchFormPlaceHolder from '@salesforce/label/c.ProductNameSearchFormPlaceHolder';//searchExternalProductsFormLwc
import ProductNameSearchFormHelpText from '@salesforce/label/c.ProductNameSearchFormHelpText';
//Constants
const OBJECT_API_NAME = 'Product2';
const FIELD_SET_API_NAME = 'Product_details';
const PRODUCT_NAME_API_FIELD = 'Name';
const REPLACED_FIELDS = {
}
const FIELDS_1_OF_3 = new Set(["Name"]);
const FIELDS_PLACEHOLDER = {Name : ProductNameSearchFormPlaceHolder }; //searchExternalProductsFormLwc
const FIELDS_HELP_TEXT = {Name : ProductNameSearchFormHelpText };
const DISPLAY_TYPE = {
    TEXTAREA : 'text',
    STRING : 'text',
    PHONE : 'tel',
    URL : 'text',
    BOOLEAN : 'checkbox',
    PICKLIST : 'picklist'
};
export default class SearchExternalAccountsFormLwc extends LightningElement {

    isLoading = true;
    fieldSetFields;
    label = {
        CustomLookup_Loading,
        Product_Name_Search_Form
    };
    @track ProductInputs = [];
    @wire(getFieldSetFieldsByFieldSetName, {objectApiName: OBJECT_API_NAME, fieldSetName : FIELD_SET_API_NAME})
    wiredFieldsToFetchFieldSet({error, data}){
        if(data){
            console.log('DATA ' + JSON.stringify(data));
            this.fieldSetFields = data;
            this.fieldSetFields.map((element) => {
/*
ELEMENT {"displayType":"STRING","fieldApiName":"ProductCode","fieldLabel":"Product Code","Required":true}
ELEMENT {"displayType":"STRING","fieldApiName":"Name","fieldLabel":"Product Name","Required":false}
ELEMENT {"displayType":"TEXTAREA","fieldApiName":"Description","fieldLabel":"Product Description","Required":false}
ELEMENT {"displayType":"URL","fieldApiName":"DisplayUrl","fieldLabel":"Display URL","Required":false}
ELEMENT {"displayType":"PICKLIST","fieldApiName":"Type","fieldLabel":"Product Type","Required":false}
*/
                console.log('ELEMENT ' + JSON.stringify(element));
                if(element.fieldApiName === PRODUCT_NAME_API_FIELD){
                    console.log('element.fieldApiName ' + element.fieldApiName);
                    element.fieldLabel = this.label.Product_Name_Search_Form; //Product Name
                    console.log('element.fieldLabel ' + element.fieldLabel);
                }
/*
Uncaught (in promise) TypeError: LWC component's @wire target property or method threw an error during value provisioning. Original error:
[Cannot add property placeholder, object is not extensible]
*/
                //element.class = 'slds-col slds-p-left_xx-small slds-p-right_xx-small slds-small-size_1-of-1 slds-medium-size_1-of-2 ';
                //element.placeholder = FIELDS_PLACEHOLDER[element.fieldApiName] ?? ""; //searchExternalProductsFormLwc
                //element.helptext = FIELDS_HELP_TEXT[element.fieldApiName] ?? "";
                //element.type = DISPLAY_TYPE[element.displayType];
                if(element.fieldApiName.includes('Name')){
                    this.ProductInputs.push(element);
                    console.log('PRODUCt INPUTS: ' + JSON.stringify(this.productInputs));
                }
                console.log('ELEMent ' + JSON.stringify(element));
            })

        }else if(error){
            this.fieldSetFields = undefined;
            console.log('IN CATCH ' +  this.fieldSetFields);
        }
    }
}