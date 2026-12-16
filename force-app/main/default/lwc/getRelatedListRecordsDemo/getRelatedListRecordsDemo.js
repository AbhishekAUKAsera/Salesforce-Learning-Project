import { LightningElement, wire, api} from 'lwc';
import { getRelatedListRecords } from 'lightning/uiRelatedListApi';

export default class GetRelatedListRecordsDemo extends LightningElement 
{
    recordList;
    @api recordId;
    @api error;
    @wire(getRelatedListRecords, {
        parentRecordId: '$recordId',
        relatedListId: 'Contacts',
        fields: ['Contact.Name','Contact.Id'] //Optional field
    })
    wiredRecord({data, error})
    {
        if(data)
        {
            console.log('DATA '+ JSON.stringify(data));
            this.recordList = data.records;
        }
        if(error)
        {
            this.error = error;
            console.error('ERROR ', error);
        }
    }

}