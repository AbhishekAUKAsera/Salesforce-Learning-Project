import { LightningElement, track, api} from 'lwc';

export default class ChildComp extends LightningElement {
    @track Message;
    @track getDataFromParent;

    @api sendData;

    @api  //we use  @api decorator to make the child component property/Method publicly available for Parent Component..
    changeMessage(strString)
    {
        this.Message = strString.toUpperCase();
    }

    clickButton(){
        this.getDataFromParent = this.sendData;
    }
    @api 
    callchildmethod(param1){
        this.getDataFromParent = param1;
        window.alert(param1.toUpperCase());
    }
}