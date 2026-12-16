import { LightningElement, track, wire} from 'lwc';
import getDataFromApex from '@salesforce/apex/mapkeyvalueapexcontroller.methodName';

export default class MapDemo extends LightningElement {
    @track mapKeyValueStore=[];

    @wire(getDataFromApex)
    getResult(result){
        console.log('RESULT ' + JSON.stringify(result));
        if(result.data){
            console.log('RESULT.DATA ' + JSON.stringify(result.data));
            for(var key in result.data){
                this.mapKeyValueStore.push({key:key,value:result.data[key]});
            }
            console.log('this.mapKeyValueStore ' + JSON.stringify(this.mapKeyValueStore));
        }
        else{
            console.log('some error occured');
        }
    }
}