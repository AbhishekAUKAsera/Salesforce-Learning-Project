import {LightningElement,api} from 'lwc';
import {createRecord} from 'lightning/uiRecordApi';
import {ShowToastEvent} from 'lightning/platformShowToastEvent';
import {CloseActionScreenEvent} from 'lightning/actions';

export default class CreateContactQuickAction extends LightningElement {

    @api recordId;
  lastName = '';
  email = '';

  handleLastName(e){ this.lastName =e.target.value; }
  handleEmail(e) {this.email=e.target.value; }

  handleCancel() { this.dispatchEvent(new CloseActionScreenEvent()); }

  handleSave() {
    if (!this.lastName) {
      this.showToast('Error','Last Name required','error');
      return;
    }
    const fields = {LastName: this.lastName, Email: this.email, AccountId: this.recordId};
    createRecord({ apiName: 'Contact', fields })
      .then(() => {
        this.showToast('Success', 'Contact created', 'success');
        this.dispatchEvent(new CloseActionScreenEvent());
      })
      .catch(err => this.showToast('Error',err.body?.message || err.message,'error'));
  }

  showToast(title, message, variant) {
    this.dispatchEvent(new ShowToastEvent({ title, message, variant }));
  }
}