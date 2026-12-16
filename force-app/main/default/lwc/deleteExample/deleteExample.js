import { LightningElement, api, track } from "lwc";
import { deleteRecord } from "lightning/uiRecordApi";
import { ShowToastEvent } from "lightning/platformShowToastEvent";
import { NavigationMixin } from "lightning/navigation";
import deleteContactRecord  from "@salesforce/apex/ContactHandler.deleteContactRecord";

export default class DeleteExample extends NavigationMixin(LightningElement) {
  @api recordId;
  @api objectApiName;

  @track error;
  handledelete(event) {
    console.log(
      "RecordId in handle Delete method " + JSON.stringify(this.recordId)
    );
    deleteRecord(this.recordId)
      .then(() => {
        const event = new ShowToastEvent({
          title: "Deletion",
          message: "Record Deleted Successfully",
          variant: "success"
        });
        this.dispatchEvent(event);
        // Navigate to a record home page after
        // the record is deleted, such as to the
        // contact home page
        /*this[NavigationMixin.Navigate]({
                    type : 'standard__objectPage',
                    attributes: {
                        objectApiName : 'Contact',
                        actionName : 'home',            
                    },
                });*/
      })
      .catch((error) => {
        this.dispatchEvent(
          new ShowToastEvent({
            title: "Error deleting record",
            message: error.body.message,
            variant: "error"
          })
        );
      });
  }

  deleteContactRec(event) {
    let contactidtobedeleted = event.currentTarget.dataset.contactid;
    deleteContactRecord({contactId : contactidtobedeleted})
    .then((data) => {
        this.dispatchEvent(
            new ShowToastEvent({
                title: 'Success',
                message: 'Record deleted',
                variant: 'success'
            })
        );
        
    })
    .catch(error => {
        this.dispatchEvent(
            new ShowToastEvent({
                title: 'Error deleting record',
                message: error.body.message,
                variant: 'error'
            })
        );
    })
    .finally(() => {
        this.isLoading = false;
    });

  }
}