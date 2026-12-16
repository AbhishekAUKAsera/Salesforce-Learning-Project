import { LightningElement, api} from 'lwc';
import { NavigationMixin } from 'lightning/navigation';
export default class InvokeCustomButton extends NavigationMixin(LightningElement) {
    apiName;
    @api recordId;
    @api objectApiName;

    get pagereference(){
        return{
            'type': 'standard__quickAction',
            'attributes' : {
                'apiName' : this.apiName
            },
            "state": {
                "objectApiName": this.objectApiName,
                "context": "RECORD_DETAIL",
                "recordId": this.recordId,
                "backgroundContext": "/lightning/r/Account/" + this.recordId + "/view"
            }
        }
    }
    handleLwcClick(){
        this.apiName = this.objectApiName + '.Create_PDF';
        this[NavigationMixin.Navigate](this.pagereference, true);
    }
    handleAuraClick(){
        this.apiName = this.objectApiName+'.LWC_embedd';
        this[NavigationMixin.Navigate](this.pagereference, true);
    }
    handleQuickClick() {
        this.apiName = 'Global.NewNote';
        this[NavigationMixin.Navigate](this.pagereference, true);
    }
}