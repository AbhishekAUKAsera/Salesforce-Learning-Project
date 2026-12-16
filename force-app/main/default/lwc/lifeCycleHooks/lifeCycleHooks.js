import { LightningElement } from 'lwc';

export default class LifeCycleHooks extends LightningElement 
{
    constructor()
    {
        super();
        alert('I am inside the Constructor.');
    }
    connectedCallback()
    {
        alert('I am inside the ConnectedCallback');
    }
    disconnectedCallback()
    {
        alert('I am inside the disconnectedCallback'); 
    }
    renderedCallback()
    {
        alert('I am inside the renderedCallback'); 
    }
    errorCallback(error, stack)
    {
        alert('I am inside the errorCallback');
    }
}