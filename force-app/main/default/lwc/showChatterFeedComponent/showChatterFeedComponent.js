import { LightningElement, track } from 'lwc';
import FetchFeedITem from '@salesforce/apex/PostFeedITemToBounty.FetchFeedITem';


export default class ShowChatterFeedComponent extends LightningElement 
{
    @track reportOptions = [];
    @track value = '';
    
    connectedCallback() 
    {
        FetchFeedITem()
            .then((result) => {
                console.log('Result ' + JSON.stringify(result));  
                this.reportOptions = result;    
            })
            .catch((error) => {
                alert('value in error calling Imperatively..: ' + JSON.stringify(error));
            });
    }
    handleChange(event)
    {
        console.log(event.target.value);
    }
}