import { LightningElement } from 'lwc';

export default class ChildComponent2 extends LightningElement 
{
    handleChange(event){
        const name=event.target.value; //holding the lightning-input value..
        const selectEvent = new CustomEvent('mycustomevent', {detail:name}); //creating the event using constructor CustomEvent..
        this.dispatchEvent(selectEvent);
    }

    handleEvent()
    {
        const myCustomevent = new CustomEvent('simple', {detail: 'THIS IS THE ALERT FROM MY END'});
        this.dispatchEvent(myCustomevent);
    }
}