import { LightningElement, wire } from 'lwc';
import { getListUi } from 'lightning/uiListApi';
import Lead_Object from '@salesforce/schema/Lead';

export default class GetListInfo extends LightningElement 
{
    @wire(getListUi, { objectApiName: Lead_Object, listViewApiName: 'All Open Leads' })
    listView({error, data}){
        if(data){
            console.log('Data ' + data);
        }
        if(error){
            console.log('Error ' + JSON.stringify(error));
        }
    }
        

    
}