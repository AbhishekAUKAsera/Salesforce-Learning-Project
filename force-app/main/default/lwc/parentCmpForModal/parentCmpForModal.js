import { LightningElement } from 'lwc';
import ModelPopUp from 'c/modelPopUp';

export default class ParentCmpForModal extends LightningElement {

    async handleClick(){
        const res = await ModelPopUp.open({
            size: "small",
            description: "This is the Modal description Here"
        });
    }
}