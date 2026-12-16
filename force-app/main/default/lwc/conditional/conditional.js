import { LightningElement, track} from 'lwc';

export default class Conditional extends LightningElement {

    currentAccount;
    @track lstAccounts = [
        {
            'Name': 'Andrew Flintoff',
            'Email' : 'fl@eng.com'
        },
        {
            'Name' : 'Makhaya Ntini',
            'Email' : 'ntin@sa.com'
        },
        {
            'Name' : 'Kevin Peterson',
            'Email' : 'kp@sa.com'
        }
    ];

    @track listValues = [
        {label : 'Andrew Flintoff', value : 'Andrew Flintoff'},
        {label : 'Makhaya Ntini', value : 'Makhaya Ntini'},
        {label : 'Kevin Peterson', value : 'Kevin Peterson'}
    ];

    accountChanged(event){
        this.currentAccount = event.target.value;
        console.log('Current Account ' + JSON.stringify(this.currentAccount ));
    }
}