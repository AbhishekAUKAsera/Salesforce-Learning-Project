import { LightningElement } from 'lwc';
import pubSub from 'c/pubSub';

export default class PubSubComp2 extends LightningElement 
{
    message;
    //we are using connectedcallback inorder to register or subscribe for that event if we don't use this we dont we able to 
    //register or subscribe for that event.and we will not able to listen for that event.
    
        connectedCallback() 
        {
            this.register();
        }
        register()
        {
            window.console.log('event registered');
            pubSub.register('simple_event', this._handleEvent.bind(this)); 
            // the name of the event must match with publisher component event so that we can send and receive data.
            //here we are using bind on line 17 because this pubSub file will not recognize where this handleEvent Method is..
        }
        _handleEvent(messageFromEvt)
        {
            window.console.log('event handled ', messageFromEvt);
            this.message = messageFromEvt ? JSON.stringify(messageFromEvt, null, "\t") : "no message payload";
    
        }
}