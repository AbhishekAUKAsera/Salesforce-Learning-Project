import { LightningElement, wire} from 'lwc';
import fetchOpptys from '@salesforce/apex/OpportunityController.fetchOpptys';
import {NavigationMixin} from 'lightning/navigation';

const COLUMNS = [
    {label : 'Name', fieldName : 'Name' },
    {label : 'Amount', fieldName : 'Amount', type : 'currency', 
        typeAttributes : {maximumFractionDigits : '2'} },
    {label : 'Account Name', fieldName : 'AccountURL',  type : 'url', 
    typeAttributes: { label: { fieldName: 'AccountName' }, target: '_blank'} }
];

export default class DatatableRowActions extends NavigationMixin(LightningElement) {
    columns = COLUMNS;

   /* constructor(){
        super();
        this.columns = this.columns.concat([
            {type : 'action', typeAttributes : { rowActions : this.getRowActions }}
        ]);
    }*/

    @wire(fetchOpptys)
    wiredAccount({error, data}){
        if(data){

            let tempRecs = [];
            console.log('Fetched Data - ' + JSON.stringify(data));

            data.forEach((record) => {
                let tempRec = Object.assign({}, record );
                console.log('TEMPREC ' + JSON.stringify(tempRec));
                if ( tempRec.AccountId ) {
                    tempRec.AccountName = tempRec.Account.Name;
                    console.log('tempRec.AccountName '  + JSON.stringify(tempRec.AccountName));
                    tempRec.AccountURL = '/' + tempRec.AccountId;
                    console.log('tempRec.AccountURL '  + JSON.stringify(tempRec.AccountURL));
                }
                tempRecs.push( tempRec );
                console.log('tempRecs '  + JSON.stringify(tempRecs));
            });
            this.availableOpportunities = tempRecs;
            console.log('availableOpportunities '  + JSON.stringify(this.availableOpportunities));
            this.error = undefined;

        } else if ( error ) {

            this.error = error;
            this.availableOpportunities = undefined;

        }
    }
}