import LightningModal from 'lightning/modal';

export default class ModelPopUp extends LightningModal  {
    handleOkay() {
        this.close("Okay");
    }
}