import { LightningElement, api } from 'lwc';

export default class AccountTile extends LightningElement 
{
    @api account;

    handleSelect(event)
    {
        event.preventDefault(); //So that we can prevent the anchor tag default behaviour..

        const SelectEvent = new CustomEvent('select', {detail : this.account.Id});
        this.dispatchEvent(SelectEvent);
    }
}