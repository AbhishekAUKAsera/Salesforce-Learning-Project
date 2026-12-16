import { LightningElement } from 'lwc';

export default class ScrollToElement extends LightningElement {

    handleScrollClick(){
        console.log('Button Clicked');
        const topDiv = this.template.querySelector('[data-id="redDiv"]');
        if(topDiv){
            topDiv.scrollIntoView({behavior: 'smooth', block: 'start', inline:'nearest'});
        }
    }
}