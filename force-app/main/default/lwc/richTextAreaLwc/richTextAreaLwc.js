import { LightningElement, api} from "lwc";
import { FlowAttributeChangeEvent, FlowNavigationBackEvent, FlowNavigationNextEvent, FlowNavigationPauseEvent, FlowNavigationFinishEvent} from 'lightning/flowSupport';
export default class RichTextAreaLwc extends LightningElement {
    @api availableActions = [];
    @api placeholder;
    @api value;
    @api label;
    @api required;
    requiredMessage = 'Value is required for this Field';
    _validity = true;

    handleChange = (event) => {
        event.preventDefault();
        this.value = event.target.value;
    }
    /*
    @api 
    handleGoNext(){
        if(this.availableActions.find(action => action === 'NEXT')){
            const navigateNextEvent = new FlowNavigationNextEvent();
            this.dispatchEvent(navigateNextEvent);
        }
    }
    @api 
    handleGoFinish(){
        const navigateNextEvent = new FlowNavigationNextEvent();
        this.dispatchEvent(navigateNextEvent);
    }*/
    @api 
    validate() {
        if(this.validateInput()){
            return{
                isValid : true
            };
        }else{
            return {
                isValid: false,
                errorMessage : this.requiredMessage
            };
        }
    }
    validateInput(){
        if(!this.value){
            this._validity = false;
        }else{
            this._validity = true;
        }
        return this._validity;
    }
}