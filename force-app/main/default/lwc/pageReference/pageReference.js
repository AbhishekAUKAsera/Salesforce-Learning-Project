import { LightningElement, api} from 'lwc';
import { NavigationMixin } from 'lightning/navigation';

export default class PageReference extends NavigationMixin(LightningElement) {
    
    navigateToObjectHome(){
        this[NavigationMixin.Navigate]({
            type : 'standard__objectPage',
            attributes : {
                objectApiName : 'Case',
                actionName : 'home'
            }
        });
    }
    navigateToRecord(){
        let pageReferenceRecord = {
            type : 'standard__recordPage',
            attributes : {
                actionName : 'view',
                recordId : '0015g000015WFImAAO',
                objectApiName : 'Account'
            },
            state : {
            }
        };
        this[NavigationMixin.Navigate](pageReferenceRecord, true);
    }
    navigateToWebPage(){
        this[NavigationMixin.Navigate]({
            type: 'standard__webPage',
            attributes : {
                url : 'https://www.youtube.com/'
            }
        },
        {
            replace : true
        });
    }
    navigateToTabPage(){
        this[NavigationMixin.Navigate]({
            type: 'standard__navItemPage',
            attributes: {
                // CustomTabs from managed packages are identified by their
                // namespace prefix followed by two underscores followed by the
                // developer name. E.g. 'namespace__TabName'
                apiName: 'LwcTabCmp'
            }
        });
    }
    navigateToRelatedList(){
    }
    navigateToRecordEditPage(){
    }
    navigateToNewRecordPage(){
    }
    navigateToList(){
        let pageReference = {
            type : 'standard__objectPage',
            attributes : {
                actionName : 'list',
                objectApiName : 'Account'
            },
            state :{
                filterName : 'Recent'
            }
        };
        this[NavigationMixin.Navigate](pageReference, true);
    }
}