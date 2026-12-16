import { LightningElement, track } from 'lwc';

export default class DynamicRecordCreationRows extends LightningElement 
{
    
    keyIndex = 0;
    @track itemList = [
        {
            id: 0
        }
    ];
    addRow() {
        ++this.keyIndex; //1
        var newItem = [{ id: this.keyIndex }]; //[{ id: 1 }]
        console.log('NEW ITEM  ' + JSON.stringify(newItem));
        this.itemList = this.itemList.concat(newItem);
        console.log('ITEM LIST ' + JSON.stringify(this.itemList));
    }

    removeRow(event) {
        console.log('event.target.accessKey ' + JSON.stringify(event.target.accessKey));
        if (this.itemList.length >= 2) {
            this.itemList = this.itemList.filter(function (element) {
                return parseInt(element.id) !== parseInt(event.target.accessKey);
            });
        }
        console.log('ITEM LIST IN REMOVE  ' + JSON.stringify(itemList));
    }
}