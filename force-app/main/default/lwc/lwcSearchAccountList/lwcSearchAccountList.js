import { LightningElement } from 'lwc';

export default class LwcSearchAccountList extends LightningElement 
{
    searchAccountAction(event)
    {
        //this.accountName = event.target.value;
        const searchString = event.target.value;
        console.log('Search String ' + searchString);
        window.clearTimeout(this.delayTimeout);
        this.delayTimeout = setTimeout(() => {
            this.accountName = searchString; 
        }, DELAY);
    }
}