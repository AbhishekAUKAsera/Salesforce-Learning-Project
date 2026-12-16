import { LightningElement, track, wire } from 'lwc';
import getDynamicTableDataList from '@salesforce/apex/DynamicLWCDataTableController.GetWrapperOfSObjectFieldColumnActionValues';


export default class Dynamic_LWC_Data_Table extends LightningElement {
    @track DataTableResponseWrappper;
    @track finalSObjectDataList;


    @wire(getDynamicTableDataList, {TableName: 'Account'})
    wiredContacts({ error, data }) 
    {
        if(data) 
        {
            console.log('Data ' + JSON.stringify(data));
            let sObjectRelatedFieldListValues = [];
            
            for (let row of data.lstDataTableData) 
            {
//ROW {"Id":"001J1000008E6tZIAS","Name":"Acme Corporation","Rating":"Warm","Industry":"Manufacturing","AnnualRevenue":5500000}
                console.log('ROW ' + JSON.stringify(row));
                const finalSobjectRow = {}
                let rowIndexes = Object.keys(row); // ["Id", "Name", "Rating", "Industry", "AnnualRevenue"]
                rowIndexes.forEach((rowIndex) => 
                {
                    const relatedFieldValue = row[rowIndex]; //row['Id'], row['name'] = 001J1000008E6tZIAS, Acme Corporation 
                    if(relatedFieldValue.constructor === Object)
                    {
                        this._flattenTransformation(relatedFieldValue, finalSobjectRow, rowIndex)        
                    }
                    else
                    {
                        finalSobjectRow[rowIndex] = relatedFieldValue;
                    }
                    
                });
                sObjectRelatedFieldListValues.push(finalSobjectRow);
            }
            this.DataTableResponseWrappper = data;
            this.finalSObjectDataList = sObjectRelatedFieldListValues;
        } 
        else if (error) 
        {
            this.error = error;
        }
    }
    
    _flattenTransformation = (fieldValue, finalSobjectRow, fieldName) => 
    {        
        let rowIndexes = Object.keys(fieldValue);
        console.log('In Flatten tran ' + JSON.stringify(rowIndexes));
        rowIndexes.forEach((key) => 
        {
            let finalKey = fieldName + '.'+ key;
            finalSobjectRow[finalKey] = fieldValue[key];
        })
    }
}