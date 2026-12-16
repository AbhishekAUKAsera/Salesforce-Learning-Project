import { LightningElement, track, api } from 'lwc';
import  pubSubStructure  from 'c/pubSubStructure';

export default class AdjacentTwoHtml extends LightningElement 
{
    @track accordionList = [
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
    connectedCallback() {
        this.callsubscriber();
    }
    subscriberCallback = event => {
        console.log('event in adjacentTWO ' + event);
        this.accordionList.forEach(item => {
            console.log('ITEM in adjacentTWO ' + JSON.stringify(item));
            if (item.name === event) {
                item.selected = true;
            } else {
                item.selected = false;
            }
        });
    };
    @api callsubscriber() {
        pubSubStructure.subscribe('accordionTriggered', this.subscriberCallback);
    }
}