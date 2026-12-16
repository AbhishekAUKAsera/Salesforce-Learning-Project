import { LightningElement } from 'lwc';
import {NavigationMixin} from 'lightning/navigation';

export default class SourceLWCAgain extends LightningElement 
{
    navigatetotargetlwccomp(){

        this[NavigationMixin.Navigate]({
            type: 'standard__component',
            attributes: {
                componentName: "c__navigateToLWCAuraCompAgain"
            },
            state: {
                c__propertyValue: '500'
            }
        });
    }
}