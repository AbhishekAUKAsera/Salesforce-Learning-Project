import { LightningElement, api} from 'lwc';

export default class ChildLwcComp extends LightningElement {

    @api
    lwcCompMethodDescription(messageFromAura){
        alert('messageFromAura :'+ messageFromAura);
    }

    handleSubstract(){
        this.dispatchEvent(new CustomEvent('substract'));
    }
    handleAdd(event){
        this.dispatchEvent(new CustomEvent('add'));
    }
    handleMultiply(event){
        const ValueForMultiply = event.target.value;
        this.dispatchEvent(new CustomEvent('multiply', {
            detail : ValueForMultiply
        }))
    }
}