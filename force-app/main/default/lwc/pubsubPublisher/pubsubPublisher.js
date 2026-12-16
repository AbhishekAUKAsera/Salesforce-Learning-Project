import { LightningElement } from 'lwc';
import { fire } from 'c/pubSub'; 
//import pubSub from 'c/pubSub';

export default class PubsubPublisher extends LightningElement 
{
    handleClick()
    {
        window.console.log('EVENT FIRING.....');
        let message ={
            "message" : 'Hello Pubsub',
            'name' : 'Abhi Kasera',
            'Singer': 'Atif Aslam'
        }
        //pubSub.fire('simplevt', message);
        fire('simplevt', message);
        fire('simple_event', message);   
        window.console.log('Event Fired ');
    }
}