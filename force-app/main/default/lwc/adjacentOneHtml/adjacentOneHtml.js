import { LightningElement } from 'lwc';
//import pubsub from '../../lib/pubsub.js'
import  pubSubStructure  from 'c/pubSubStructure';

export default class AdjacentOneHtml extends LightningElement 
{
    buttonHandler(evt)
    {
        /* eslint-disable no-console */
        console.log('evt.target.innerText ' + evt.target.innerText);
        this.eventPublisher(evt.target.innerText); 
    }
    eventPublisher(data) 
    {
        pubSubStructure.publish('accordionTriggered', data);
    }
}