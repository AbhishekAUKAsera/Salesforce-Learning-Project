import { LightningElement, api} from 'lwc';

export default class ChildApexHours extends LightningElement {
    @api message;
    @api countValue=0;

    @api 
    childCompMethod(name){
        this.message = name.toUpperCase();
    }

    @api
    maximizeCounter(){
        //this.countValue = this.countValue + 100;
        this.countValue += 100;
    }

    handleClick(){
        const event = new CustomEvent('btnclick', {
            detail : { 
                key : '0015g000015VmsEAAS',
                value: 'All Indian Council for Technical Education ' + this.message,
            }
        });
        this.dispatchEvent(event);
    }
}