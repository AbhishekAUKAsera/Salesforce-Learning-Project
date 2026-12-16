import { LightningElement, api} from 'lwc';

export default class AriaAttributeDemo extends LightningElement {
    innerLabel;
    pressed;

    @api 
    get ariaLabel(){
        return this.innerLabel;
    }

    set ariaLabel(value){
        this.innerLabel = value;
    }

    @api
    get ariaPressed() {
        return this.pressed;
    }

    set ariaPressed(newValue) {
        this.pressed = newValue;
    }
}