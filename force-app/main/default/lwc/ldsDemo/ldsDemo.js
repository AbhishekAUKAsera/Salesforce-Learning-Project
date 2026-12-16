import { LightningElement } from 'lwc';

export default class LdsDemo extends LightningElement {
    handleError(){
        alert('Error Occured');
    }
    handleSuccess(){
        alert('handle Success');
    }
    handleSubmit(){
        alert('handle Submition');
    }
}