import { LightningElement, wire, track } from 'lwc';
import { getRelatedListInfo } from 'lightning/uiRelatedListApi';

export default class GetRelatedListInfoDemo1 extends LightningElement 
{
    @track relatedListData = [];
    @track deeperrelatedListData;
    @wire(getRelatedListInfo, {
        parentObjectApiName:'Account', //This is an APi Name of Parent Object for which you want to get the related objects     
        relatedListId: 'Contacts' //Api name of related List Object
        //recordTypeId : '' //Optional
    })
    listInfoHandler({data, error})
    {
        if(data)
        {
            console.log(JSON.stringify(data));
            this.relatedListData.push(data.displayColumns);
            console.log('this.relatedListData ' + JSON.stringify(this.relatedListData));
            
            for (var index = 0; index < this.relatedListData.length; index++) {
               // console.log('relatedListData[index] ' + JSON.stringify(this.relatedListData[index]));
                this.deeperrelatedListData = this.relatedListData[index];
                console.log('this.deeperrelatedListData ' + this.deeperrelatedListData);
             }
        }
        if(error)
        {
            console.error(error);
        }
    }
}