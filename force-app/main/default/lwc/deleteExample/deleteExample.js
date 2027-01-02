import { LightningElement, api, track, wire } from "lwc";
import { deleteRecord } from "lightning/uiRecordApi";
import { ShowToastEvent } from "lightning/platformShowToastEvent";
import { NavigationMixin } from "lightning/navigation";
import { getListUi } from 'lightning/uiListApi';
import CONTACT_OBJECT from "@salesforce/schema/Contact";
import deleteContactRecord  from "@salesforce/apex/ContactHandler.deleteContactRecord";

export default class DeleteExample extends NavigationMixin(LightningElement) {
  @api recordId;
  @api objectApiName;

  @track error;
  @wire(getListUi, { objectApiName: CONTACT_OBJECT })
  wiredContactRecords({ data, error }) {
    if (data) {
      this.contactRecords = data.records;
    } else if (error) {
      this.error = error;
      this.dispatchEvent(
        new ShowToastEvent({
          title: "Error fetching contacts",
          message: error.body.message,
          variant: "error"
        })
      );
    }
  }

  handledelete(event) {
    console.log(
      "RecordId in handle Delete method " + JSON.stringify(this.recordId)
    );
    if (this.recordId) {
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
        
        // Refresh the contact list after deletion
        this.wiredContactRecords.__run();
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