import { LightningElement } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

/*step 1 => Create an ES6 Module */
const showToast = (variant='info', mode='dismissable', title, message) => {
    const event = new ShowToastEvent({
        title : title,
        message : message,
        mode : mode,
        variant : variant
    });
    return event;
}

const showAlert = () => {
    /*eslint-disable*/
    alert('I am inside an Other module');
}

/*Export the module */
export{showToast, showAlert}