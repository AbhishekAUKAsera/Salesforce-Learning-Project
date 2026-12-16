import { LightningElement, wire, track} from 'lwc';
import retrieveFiles from '@salesforce/apex/LWCExampleController.retrieveFiles';
import {NavigationMixin} from 'lightning/navigation';
export default class FilePreviewInLwc extends NavigationMixin(LightningElement)  {

     // reactive variables
     @track files;

    @wire(retrieveFiles)
    filesData({error, data}){
        if(data){
            this.files = data;
            console.log('this.files ' + JSON.stringify(this.files));
        }
        if(error){
            window.console.log('error ===> '+JSON.stringify(error));
        }
    }
        // when you click the preview button this method will call and
    // it will show the preview of the file based on ContentDocumentId
    filePreview(event) {
        // Naviagation Service to the show preview
        this[NavigationMixin.Navigate]({
            type: 'standard__namedPage',
            attributes: {
                pageName: 'filePreview'
            },
            state : {
                // assigning ContentDocumentId to show the preview of file
                selectedRecordId:event.currentTarget.dataset.id
            }
          })

    }

}