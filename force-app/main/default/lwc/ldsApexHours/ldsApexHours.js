import { LightningElement } from 'lwc';
import { NavigationMixin } from 'lightning/navigation';

export default class LdsApexHours extends NavigationMixin(LightningElement) {

    recordId = '0015g00000oN6D7AAK';

    handleError(){
        window.alert('Error Occured');
    }
    handleSuccess(){
        alert('Record Created');
    }
    handleSubmit(){
        alert('form submitted');
    }
    navigateToRecordPage(){
        this[NavigationMixin.Navigate]({
            type: 'standard__recordPage',
            attributes: {
                recordId: this.recordId,
                objectApiName: 'Account',
                actionName: 'view'
            },
        });  
    }
    navigateToObjectPage(){
        this[NavigationMixin.Navigate]({
            type : 'standard__objectPage',
            attributes : {
                actionName : "home",
                objectApiName : 'Account'
            }
        });
    }
    navigateToRelatedObjectPage(){
        this[NavigationMixin.Navigate]({
            type: 'standard__recordRelationshipPage',
            attributes: {
                recordId: this.recordId,
                objectApiName: 'Account',
                relationshipApiName: 'Contacts',
                actionName: 'view'
            },
        });
    }
    createNewAccountRecord(){
        this[NavigationMixin.Navigate]({
            type: 'standard__objectPage',
            attributes: {
                objectApiName: 'Account',
                actionName: 'new'
            },
        });
    }
}