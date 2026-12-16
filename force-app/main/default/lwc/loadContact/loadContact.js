import { LightningElement, api, track, wire } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { getRecord, getFieldValue, createRecord } from 'lightning/uiRecordApi';
import FIRST_NAME from '@salesforce/schema/Contact.FirstName';
import LAST_NAME from '@salesforce/schema/Contact.LastName';
import Phone_Field from '@salesforce/schema/Contact.Phone';
import Contact_EMAIL from '@salesforce/schema/Contact.Email';
import Account_Name from '@salesforce/schema/Contact.Account.Name';
import CONTACT_OBJECT from '@salesforce/schema/Contact'

const FIELDS = ['Contact.FirstName', 'Contact.LastName', 'Contact.Phone', 'Contact.Email', 'Contact.Account.Name'];

export default class LoadContact extends LightningElement 
{
    @api recordId;
    @track contact;
    @track name;
    @track phone;
    @track email;
    @track AccountName;

    @wire(getRecord, {recordId : '$recordId', fields : FIELDS, modes: ['View'], layoutTypes: ['Full'] })
    wiredRecord({error, data})
    {
        if(error)
        {
            let message = 'Unknown error';
            if(Array.isArray(error.body)){
                message = error.body.map(e => e.message).join(', ');
            }else if (typeof error.body.message === 'string'){
                message = error.body.message;
            }
        }
        else if(data)
        {
            this.contact = data;
            console.log('CONTACT INFO..: ', this.contact);
            this.name = this.contact.fields.LastName.value;
            this.phone = this.contact.fields.Phone.value;
            this.AccountName = this.contact.fields.Account.value.fields.Name.value;
            console.log('Contact Phone..: '+ this.phone);
            console.log('Account Name..: '+ this.AccountName);
        }
    }
    get FirstNameInfo()
    {
        return getFieldValue(this.contact, FIRST_NAME); 
    }
    get LastNameInfo()
    {
        return getFieldValue(this.contact, LAST_NAME); 
    }
    get PhoneInfo()
    {
        return getFieldValue(this.contact, Phone_Field); 
    }
    get EmailInfo()
    {
        return getFieldValue(this.contact, Contact_EMAIL); 
    }
    get AccountNameInfo()
    {
        return getFieldValue(this.contact, Account_Name); 
    }

    handleSave()
    {
        alert('Preparing the Record..');
        const fields = {};
        fields[FIRST_NAME.fieldApiName] = 'Creating Record';
        fields[LAST_NAME.fieldApiName] = 'Through Create Record';
        //fields[Phone_Field.fieldApiName] = '8688926380';
        fields[Contact_EMAIL.fieldApiName] = 'createRecord@twitter.com';
       // fields[Account_Name.fieldApiName] = 'Account Through Create Record again';
        let recordInfo = {
            apiName : CONTACT_OBJECT.objectApiName,
            fields : fields
        }
        alert('Creating the Record..');
        createRecord(recordInfo)
            .then(record => {
               // console.log('RECORD CREATED..: ', record);
                this.dispatchEvent(
                    new ShowToastEvent({
                    title : 'SUCCESS TITLE!',
                    message : 'Record Create Kar diya handleSave MEthod k Through by utilizing createRecord..',
                    variant : 'success',
                    }),
                );
            })
            .catch(error => {
                    let message = 'Unknown error';
                    if(Array.isArray(error.body))
                    {
                        message = error.body.map(e => e.message).join(', ');
                    }
                    else if (typeof error.body.message === 'string')
                    {
                        message = error.body.message;
                    }
                    this.dispatchEvent(
                        new ShowToastEvent({
                            title : 'Error Creating Contact',
                            message : 'Record Cant be created there is some error' ,
                            variant : 'error',
                        }),
                    );
            });
    }
}