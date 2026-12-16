import { LightningElement } from 'lwc';
import { NavigationMixin } from 'lightning/navigation';
import { encodeDefaultFieldValues } from 'lightning/pageReferenceUtils';

export default class NavToNewRecordWithDefaults extends NavigationMixin(LightningElement) 
{
    navigateToNewContactWithDefaults()
    {
        const defaultValues = encodeDefaultFieldValues({
            FirstName : 'Morag',
            LastName : 'Default',
            LeadSource : 'Other'
        });

        console.log(defaultValues);

        this[NavigationMixin.Navigate]({
            type : 'standard__objectPage',
            attributes : {
                objectApiName : 'Lead',
                actionName : 'new'
            },
            state : {
                defaultFieldValues: defaultValues
            }
        })
    }
}