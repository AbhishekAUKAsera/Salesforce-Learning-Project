import { LightningElement, wire, track } from 'lwc';
import getImages from '@salesforce/apex/GetDocuments.getImages';

export default class UseDocumentObject extends LightningElement {

    @track allRecordsFromDocumentObject=[];
    @track imagesArray= [];
    sfdcBaseURL;
    
    @wire(getImages)
    documentRecords({data, error})
    {
        this.sfdcBaseURL = window.location.origin;
        console.log('SFDCBASEURL ' + this.sfdcBaseURL);

        if(data){
            console.log('What is DATA ' + JSON.stringify(data));
            this.allRecordsFromDocumentObject = data;
            let documentRecords = this.allRecordsFromDocumentObject;
            documentRecords.forEach(element => {
                this.imagesArray.push({ url: this.sfdcBaseURL+'/servlet/servlet.FileDownload?file='+ element.Id})
            });
        }
        else if(error){
            console.log('error in getting images===>' +JSON.stringify(error));
        }
    }
}