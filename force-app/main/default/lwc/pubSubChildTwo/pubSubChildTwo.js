import { LightningElement } from 'lwc';
import pubSub from 'c/pubSub'; //importing pubsub library..

export default class PubSubChildTwo extends LightningElement 
{
    accordionList = [
        {
            id: 1,
            name: 'Success',
            selected: false,
            className: 'accordion success'
        },
        {
            id: 2,
            name: 'Info',
            selected: false,
            className: 'accordion info'
        },
        {
            id: 3,
            name: 'Warning',
            selected: false,
            className: 'accordion warning'
        },
        {
            id: 4,
            name: 'Danger',
            selected: false,
            className: 'accordion danger'
        }
    ];
    //Here we are subscribing so we don't need button as the component loads we need the data..
    connectedCallback(){
        this.callsubscriber()
    }
    callsubscriber(){
        pubSub.Subscribe('accordionTriggered', this.subscriberCallback)
    }
    subscriberCallback=(event)=>{
        let updatedList = this.accordionList.map(item=>{
            return item.name === event ? { ...item, selected: true } : { ...item, selected: false }
        })
        this.accordionList = [...updatedList]
    }
}