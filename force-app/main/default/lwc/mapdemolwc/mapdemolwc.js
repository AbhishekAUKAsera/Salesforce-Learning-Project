import { LightningElement, track, wire } from 'lwc';
import getDataFromApex from '@salesforce/apex/mapkeyvalueapexcontroller.methodName';

export default class Mapdemolwc extends LightningElement 
{
    @track mapkeyvaluestore=[];

    @wire(getDataFromApex)
    getReults(result)
    {
        console.log('Result '+ JSON.stringify(result));
        if(result.data)
        {
            console.log('Result.Data '+ JSON.stringify(result.data));
            for(var key in result.data)
            {
                this.mapkeyvaluestore.push({key:key,value:result.data[key]});
            }
            console.log('mapkeyvaluestore '+ JSON.stringify(this.mapkeyvaluestore));
        }
        else{
            console.log('some error occured');
        }
    }

}