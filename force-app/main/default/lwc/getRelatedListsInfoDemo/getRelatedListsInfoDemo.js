import { LightningElement, wire } from 'lwc';
import { getRelatedListInfo } from 'lightning/uiRelatedListApi';
import ACCOUNT_OBJECT from '@salesforce/schema/Account';

export default class GetRelatedListsInfoDemo extends LightningElement 
{
    error;
    displayColumns;
    @wire(getRelatedListInfo, { parentObjectApiName: ACCOUNT_OBJECT, relatedListId: 'Contacts', recordTypeId: '012000000000000AAA'})
    listInfo({ error, data }) 
    {
        if(data)
        {
            console.log('DATA..: ' + JSON.stringify(data));
            this.displayColumns = data.displayColumns;
            this.error = undefined;
        }
        else if(error)
        {
            console.error('ERROR..: '+ error);
            this.error = error;
            this.displayColumns = undefined;
        }
    }
}