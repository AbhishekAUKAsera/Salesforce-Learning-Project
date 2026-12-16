import { LightningElement, track, wire} from 'lwc';
import getJSONString from '@salesforce/apex/JSONController.getJSONString';
import {UserWrapper} from './userWrapper';

export default class JsonToWrapperExample extends LightningElement {

    @track users = [];
    @track error;

    @wire(getJSONString)
    wiredJSON({error, data}){
        if (data) {
            try {
                console.log('DATA 1' + data);
                console.log('DATA 2' + JSON.stringify(data));
                console.log('DATA 3' + JSON.parse(data));
                console.log('DATA 4' + JSON.stringify(JSON.parse(data)));
                console.log('DATA 5' + JSON.parse(JSON.stringify(data)));
                const parsedData = JSON.parse(data);
                this.users = parsedData.map(user => new UserWrapper(user.name, user.email));
            } catch (e) {
                this.error = 'Error parsing JSON: ' + e.message;
            }
        } else if (error) {
            this.error = error;
        }
    }
}