import { LightningElement, track } from 'lwc';
import processCursor from '@salesforce/apex/CursorController.processCursor';

export default class ProcessLargeDataset extends LightningElement {
    @track cursorWrapper = {
        position : 48,
        batchSize : 12,
        records : null,
        stringlocator: null
    }

    connectedCallback(){
        this.callNextChunkFromCursor(true);        
    }

    async callNextChunkFromCursor(isloading) {
        try {
            let result = await processCursor({ wrapper: this.cursorWrapper });
            this.cursorWrapper = JSON.parse(JSON.stringify(result));
        } catch (error) {
            console.log(error);
        }
    }
}