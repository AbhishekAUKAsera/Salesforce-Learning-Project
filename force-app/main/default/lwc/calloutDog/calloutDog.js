import { LightningElement } from 'lwc';
import fetchDog from '@salesforce/apex/DogAPIController.fetchRandomDog';
export default class CalloutDog extends LightningElement {
    boolShowImage = false;
    boolShowSpinner = false;
    strUrl;
    handleClick(){
        this.boolShowSpinner = true;
        this.boolShowImage = false;
        fetchDog({}).then(response => {
//RESPONSE in Calloutdog {"message":"https:\/\/images.dog.ceo\/breeds\/shihtzu\/n02086240_6463.jpg","status":"success"}
            console.log('RESPONSE in Calloutdog ' + response);
            console.log('After Parsing Response ' + JSON.parse(response));
            this.strUrl = JSON.parse(response).message;
            console.log('this.strUrl ' + this.strUrl);
            this.boolShowImage = true;
            this.boolShowSpinner = false;
        }).catch(error => {
            console.log('Error: ' +error.body.message);
        });
    }
}