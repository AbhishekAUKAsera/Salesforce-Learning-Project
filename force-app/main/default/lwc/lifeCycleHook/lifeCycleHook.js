import { LightningElement, api} from 'lwc';
import firsttemplate from './lifeCycleHook.html';
import secondtemplate from './lifeCycleHook2.html';

export default class LifeCycleHook extends LightningElement {

    @api templateno = 'temp1';

    constructor(){
        super();
        console.log('Inside Constructor');
    }

    connectedCallback(){
        console.log('Inside Connected Callback');
    }

    disconnectedCallback(){
        console.log('Inside Disconnected Callback');
    }
    changeTemplate(){
        console.log('Inside changeTemplate Method');
        if(this.templateno === 'temp1'){
            this.templateno = 'temp2';
        }
        else{
            this.templateno = 'temp1';
        }
    }
    render(){
        console.log('Inside Render MEthod');
        if(this.templateno === 'temp1')
            return firsttemplate;
        else
           return secondtemplate;
    }
    renderedCallback(){
        console.log('Inside Rendered Callback');
    }
    //child component throw the errorhandled in errorCallback of parent
    errorCallback(error, stack){
        console.log('inside error callback ' +  error);
        alert('error ' + error);
    }
}