import { LightningElement, track} from 'lwc';

export default class ChildBubbleComposedDemo extends LightningElement {

    @track message = 'Triggering event and passing message';

    handleClick(){
        const selectEvent = new CustomEvent('buttonclick',
        {
            bubbles : true,
            composed : false,
            detail : this.message,
        });
        this.dispatchEvent(selectEvent);
    }
}