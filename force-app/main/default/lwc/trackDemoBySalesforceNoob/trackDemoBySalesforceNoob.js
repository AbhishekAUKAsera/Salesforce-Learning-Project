import { LightningElement, track} from 'lwc';

export default class TrackDemoBySalesforceNoob extends LightningElement {

    @track fullName = {firstName : '',  lastName : ''};

    handleChange(event){
        const field = event.target.name;

        if(field === 'first Name'){
            this.fullName.firstName = event.target.value;
        }
        else if(field === 'last Name'){
            this.fullName.lastName = event.target.value;
        }
    }
}