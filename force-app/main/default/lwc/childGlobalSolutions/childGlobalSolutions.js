import { LightningElement, track} from 'lwc';

export default class ChildGlobalSolutions extends LightningElement {
    @track message = 'This is from child Global Solutions';

    handleClick(){
        const selectEvent = new CustomEvent('buttonclick', 
        {
            bubbles : true,
            composed : true,
            detail : this.message,
        });
        this.dispatchEvent(selectEvent);
    }
}