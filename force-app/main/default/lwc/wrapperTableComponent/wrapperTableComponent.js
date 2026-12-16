import { LightningElement, wire} from 'lwc';
import getAccList from "@salesforce/apex/wrapperTable.getAccounts";
export default class WrapperTableComponent extends LightningElement {

    selectedAccounts = [];
    accList;
    @wire(getAccList)
    wiredRecord({error, data}){
        if (error) {
            console.log('error.body ' + error.body);
            let message = "Unknown error";
            if (Array.isArray(error.body)) {
              message = error.body.map((e) => e.message).join(", ");
              console.log('MESSAGE  ' + message);
            } else if (typeof error.body.message === "string") {
              message = error.body.message;
              console.log('error.body.message  ' + error.body.message);
            }
        } 
        else if (data) {
            this.accList = JSON.parse(data);
            console.log('this.accList ' + JSON.stringify(this.accList));
        }
    }
    handleAllChange(event) {
        for (var i = 0; i < this.accList.length; i++) {
          this.accList[i].isSelected = event.target.checked;
          console.log('handleAllChange ' + JSON.stringify(this.accList[i].isSelected));
        }
    }
    handleCheckChange(event) {
        console.log('INDEX ' + event.target.value);
        this.accList[event.target.value].isSelected = event.target.checked;
        console.log('this.accList[event.target.value].isSelected ' + JSON.stringify(this.accList[event.target.value].isSelected));
    }
}