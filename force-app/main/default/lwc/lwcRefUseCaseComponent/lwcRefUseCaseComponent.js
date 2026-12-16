import { LightningElement } from 'lwc';

export default class LwcRefUseCaseComponent extends LightningElement {

    MagicMethod(){
        setTimeout(() => {
            this.refs.mainDiv.classList.remove('slds-hide');
        }, 1500);
    }
}