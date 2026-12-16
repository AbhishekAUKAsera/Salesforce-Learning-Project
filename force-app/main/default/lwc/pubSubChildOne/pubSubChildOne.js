import { LightningElement } from 'lwc';
import pubSub from 'c/pubSub'; //importing pubsub library..

export default class PubSubChildOne extends LightningElement 
{
    buttonHandler(evt){
        console.log('evt.target.innerText ' + evt.target.innerText);
        this.eventPublisher(evt.target.innerText)
    }
    eventPublisher(data){
        pubSub.publish("accordionTriggered", data)
    }
}