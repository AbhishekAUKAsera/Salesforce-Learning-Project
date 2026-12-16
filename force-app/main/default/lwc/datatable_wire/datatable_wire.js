import { LightningElement, track, wire} from 'lwc';
import wireCall from '@salesforce/apex/DataTableDemoController.wireCall';

const columns = [
    { label : 'Employee Name', fieldName : 'empName', type:'text'},
    { label : 'Phone', fieldName : 'empPhone', type:'text'},
    { label : 'Email', fieldName : 'empEmail', type:'text'},
    { label: 'Website', fieldName: 'empWebsite', type:"url" } 
]

export default class Datatable_wire extends LightningElement 
{
    columns = columns;
    @track dataRow;
    @track totalRecords;

    @wire(wireCall, {recToReturn : 10} )
    wireMethodCallback({ error, data }) {
        console.log('Callout Js');
        console.log('What is in Data ' + JSON.stringify(data));
        if(data)
        {
            this.dataRow = data;
            this.totalRecords = data.length;
            console.log(data );
            console.log(this.dataRow );
        }
    }
}