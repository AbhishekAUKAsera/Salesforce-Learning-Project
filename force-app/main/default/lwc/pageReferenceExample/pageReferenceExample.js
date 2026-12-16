import { LightningElement, wire } from "lwc";
import { CurrentPageReference } from 'lightning/navigation';
export default class PageReferenceExample extends LightningElement {
    recordId;
    @wire(CurrentPageReference)
    getPageReference(pageRef) {
        if (pageRef?.state?.recordId) {
            this.recordId = pageRef.state.recordId;
            window.alert('RecordID ' + this.recordId);
        }
    }
}