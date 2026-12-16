import { LightningElement, track, api, wire } from 'lwc';

export default class DynamicTable extends LightningElement {
    @api columnList;
    @api title;
    @track columns;
    @track objectApiName;
    @track pickListvalues;
    @track rows = [{ uuid: this.createUUID()}];
    connectedCallback() {
        let cleanedColumnList = this.columnList[0] === '\\' ? this.columnList.substring(1) : this.columnList;
        console.log('cleanedColumnList:  ' + JSON.stringify(cleanedColumnList));
        if(cleanedColumnList)
        {
            this.columns = cleanedColumnList;
        }
    }

    createUUID() {
        return 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'.replace(/[xy]/g, function(c) {
            var r = Math.random() * 16 | 0, v = c == 'x' ? r : (r & 0x3 | 0x8);
            return v.toString(16);
          });
    }

    @api
    retrieveRecords() {
        let rows = Array.from(this.template.querySelectorAll("tr.inputRows") );
        console.log('rows in dynamicTable retrieveRecords(): ' + JSON.stringify(rows));
        var records=[];
        rows.map(row => {
            let texts = Array.from(row.querySelectorAll(".fields"));
            console.log('texts in dynamicTable retrieveRecords(): ' + JSON.stringify(texts));
            if(texts)
            {
                var textVal=this.fieldValues(texts);
                console.log('textVal in dynamicTable retrieveRecords(): ' + JSON.stringify(textVal));
                records=[...records,textVal];
            }
        });
        console.log('records in dynamicTable retrieveRecords(): ' + JSON.stringify(records));
        return records;
    }
    fieldValues(cells)
    {
        return cells.reduce((record, cell) => {
            console.log('record on line 47 ' + JSON.stringify(record));
            console.log('cell on line 48 ' + JSON.stringify(cell));
            let inputVal = cell.inputValue();
            console.log('inputVal in fieldValues() in dynamicTable ' + JSON.stringify(inputVal));
            if(inputVal.value!=undefined)
            {
                record[inputVal.field] = inputVal.value;
                console.log('record in fieldValues() in dynamicTable ' + JSON.stringify(record));
            }
            return record;
        }, {});
    }
    removeRow(event) {
        this.rows.splice(event.target.value, 1);
    }
    
    addRow() {
        this.rows.push({ uuid: this.createUUID()});
    }
}