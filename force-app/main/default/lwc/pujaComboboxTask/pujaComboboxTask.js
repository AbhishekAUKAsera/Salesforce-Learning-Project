import { LightningElement, wire, track, api } from 'lwc';
import { getPicklistValues} from 'lightning/uiObjectInfoApi';
import getPicklistFieldValues from '@salesforce/apex/PujaApexClass.getPicklistFieldValues';


export default class PujaComboboxTask extends LightningElement 
{
  
    @track IndustryOptions = [];
    @track RatingOptions = [];
    @track error;
    IndustryValue;
    RatingValue;

    connectedCallback()
    {
        getPicklistFieldValues({ObjectName : 'Account', strPicklistField : 'Industry'})
            .then((result) => {
                this.IndustryOptions = result;
            })
            .catch((error) => {
                console.log('value in error calling Imperatively..: ' + error);
            });
    }
    //************************************************************************** */
    @wire(getPicklistFieldValues, {
        ObjectName : 'Account',
        strPicklistField : 'Rating'
    })
    wiredPicklistValue({data, error}){
        if(data) {
            console.log('data ', data);
            this.RatingOptions = data;
            console.log('this.RatingOptions ', this.RatingOptions);
        }
        if(error)
        {
            this.error = error;
            console.log(` Error while fetching Picklist values  ${error}`);
        }
    }
    //**************************************************************************** */

    handleIndustryChange(event)
    {
        if(event.target.value === 'Banking')
        {
            this.RatingValue = 'Hot';
        }
        if(event.target.value === 'Apparel')
        {
            this.RatingValue = 'Warm';
        }
    }
}