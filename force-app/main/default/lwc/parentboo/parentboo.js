import { LightningElement } from 'lwc';

export default class Parentboo extends LightningElement 
{
    constructor()
    {
        super();
        console.log('constructor on the parent is called');
    }
    connectedCallback()
    {
        console.log('Connected callback on the parent is called');
    }
    renderedCallback()
    {
        console.log('Rendered callback on the parent is called..');
    }
    disconnectedCallback()
    {
        console.log('Disconnected callback on the parent is called..');
    }
}