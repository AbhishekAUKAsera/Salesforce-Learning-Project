import { LightningElement, track } from 'lwc';

export default class ParentComponent2 extends LightningElement 
{
    @track msg;
    @track anotherventmsg;

    handleCustomEvent(event)
    {
        this.msg = event.detail;
    }
    handleSimpleEvent(event)
    {
        this.anotherventmsg = event.detail;
    }
    myCustomevent(event)
    {
        alert(event.detail);
    }
}