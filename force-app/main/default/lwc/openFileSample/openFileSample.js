import { LightningElement } from 'lwc';
import { NavigationMixin } from 'lightning/navigation';

export default class OpenFileSample extends NavigationMixin(LightningElement) 
{
    navigateToFiles()
    {
        this[NavigationMixin.Navigate]({
            type : 'standard__namedPage',
            attributes : {
                pageName : 'filePreview'
            },
            state : {
                recordIds : '0015g00000VfPqNAAV',
                selectedRecordId : '0015g00000VfPqNAAV'
            }
        })
    }
}