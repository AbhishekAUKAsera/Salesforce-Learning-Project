import { LightningElement, api} from 'lwc';

export default class SampleHeaderlessAction extends LightningElement {

    @api invoke(){
       console.log('###Hello World ');
    }
}