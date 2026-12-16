import { LightningElement, track } from 'lwc';

export default class ConnectedCallbackDemo1 extends LightningElement 
{
    @track variable;   
   connectedCallback(){
        //this.template.querySelector('div');
        console.log('In connected Call back 1 ' + this.template.querySelector('lightning-button'));
        console.log('In connected Call back 2 ' +this.template.querySelector('div'));
        console.log('In connected Call back 3 ' +this.template.querySelector('h1'));
   }    
}