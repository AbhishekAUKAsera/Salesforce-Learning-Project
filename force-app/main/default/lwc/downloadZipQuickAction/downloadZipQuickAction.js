import { LightningElement, api, track} from 'lwc';
import getFiles from '@salesforce/apex/DownloadZip.getFiles';
import { NavigationMixin } from 'lightning/navigation';

export default class DownloadZipQuickAction extends NavigationMixin(LightningElement) {
    @api recordId;
    @track fileIds = '';
    @api invoke(){
        getFiles({recordId : this.recordId})
          .then(result => {
            console.log('Content Version Ids ' + result);
            let fileList = JSON.parse(JSON.stringify(result));
            console.log('fileList ' + fileList);
            if(fileList != ''){
                for(let i in  fileList){
                    this.fileIds += fileList[i] + '/';
                    console.log('FILEIDS ' + this.fileIds);
                }
            }
            console.log('OUTSIDE FILE IDS ' + this.fileIds); 
            //OUTSIDE FILE IDS 0685g00000Fsd33AAB/0685g00000FsdNuAAJ/0685g00000FsdNaAAJ/0685g00000Fsd32AAB/
            if(this.fileIds.length > 0){
                this.fileIds = this.fileIds.replace(/.$/, "?");
            }
            console.log('FILE IDS AFTER REPLACING ' + this.fileIds);

            const config = {
                type : 'standard__webPage',
                attributes : {
                    url : '/sfc/servlet.shepherd/version/download/' + this.fileIds
                }
            };
            this[NavigationMixin.Navigate](config);
        })
        .catch(error => {
            console.log('Error in Catch ' + JSON.stringify(error));
        });
    }
}