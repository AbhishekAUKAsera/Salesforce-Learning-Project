import { LightningElement, api} from 'lwc';

export default class ChildCompDemo extends LightningElement {
    
    @api childcompname='Name of comp is childemocomp';
    @api childcompdescription='Description of comp is testing';

    handlebuttonclick(){
       const evt= new CustomEvent('myfirstevent', {detail:{childCompName:this.childcompname,childCompDescription:this.childcompdescription}});
       this.dispatchEvent(evt);
    }
}