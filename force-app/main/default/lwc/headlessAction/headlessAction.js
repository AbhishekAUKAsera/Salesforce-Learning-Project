import { LightningElement, api} from 'lwc';

export default class HeadlessAction extends LightningElement {

    @api invoke(){
        console.log('This is a Headless Quick Action. Have a Good Day');
    }
}