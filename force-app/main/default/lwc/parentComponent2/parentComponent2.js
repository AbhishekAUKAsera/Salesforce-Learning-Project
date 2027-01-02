import { LightningElement, track } from 'lwc';

export default class ParentComponent2 extends LightningElement 
{
    @track msg;
    @track anotherventmsg;

    handleCustomEvent(event)
    {
        this.msg = event.detail;
        console.log('The value from child component is: ' + this.msg);
    }
    handleSimpleEvent(event)
    {
        this.anotherventmsg = event.detail;
        console.log('The value from simple event is: ' + this.anotherventmsg);
    }
    handleAlert(event)
    {
        window.alert(event.detail);
    }
}