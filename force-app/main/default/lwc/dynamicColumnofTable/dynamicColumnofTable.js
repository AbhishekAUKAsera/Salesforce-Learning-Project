import { api, LightningElement, track, wire} from 'lwc';
import getField from '@salesforce/apex/DynamicColumnTableHandler.getAllColumnsDetail';  
import getAllData from '@salesforce/apex/DynamicColumnTableHandler.showAddData';

export default class DynamicColumnofTable extends LightningElement 
{
    @track iscolumnWindow = false;
    @track fieldsForColumn = [];
    @track allFields = [];
    @track allSelectedField = [];
    @track columnArrays = [];
    @track minField;
    @track maxField;
    @api objectData = [];

    @api
    get fieldsForColumns(){
        return this.fieldsForColumn;
    }
    set fieldsForColumns(val){
    }
    @wire(getField, {ObjectApiName : 'Lead'})
    setObjectField({error, data}){
        if(data){
//fieldToLabelMap {AccountNumber=Account Number, AccountSource=Account Source, Account_Details__c=Account Details, Account_External_Id__c=Account External Id}
            const fields = [];
            for(let key in data){
                fields.push({
                    label : data[key],
                    value : key
                })
            }
            this.allFields = fields;
            console.log('ALL FIELDS ' + JSON.stringify(this.allFields));
//ALL FIELDS [{"label":"Lead ID","value":"Id"},{"label":"Deleted","value":"IsDeleted"}]
        }
        else if(error){
            console.log(error);
        }
    };
    updateSelectedColumns(event)
    {
        const valueSelected = event.target.value;
        this.allSelectedField = valueSelected;
        console.log('ALL SELECTED FIELDS ' + JSON.stringify(this.allSelectedField));
    }
    showColumnSelectionWindow(event){
        this.iscolumnWindow = true;
    }
    closeModel(event)
    {
        const eventname = event.target.name;
        console.log('EVENT Name In Modal ' + JSON.stringify(eventname));
        if(eventname === 'saveAction')
        {
            const selectedFields = this.allSelectedField;
            const addFields = [];
            const fieldAPI = [];
            for(let i = 0; i < selectedFields.length; i++)
            {
                for(let key in this.allFields){
                    if(this.allFields[key].value === selectedFields[i]){
                        addFields.push({
                            label : this.allFields[key].label,
                            fieldName : this.allFields[key].value
                        });
                        fieldAPI.push(this.allFields[key].value);
                    }
                }
            }
            this.fieldsForColumn = addFields;
            this.columnArrays = fieldAPI;
            console.log('COLUMN arrays ' +JSON.stringify(this.columnArrays) + 'TYPEOF ' + typeof(this.columnArrays));//COLUMN arrays ["Id","IsDeleted","FirstName","LastName"]
            const params = {
                columnNames: this.columnArrays,
                objectName: 'Lead',
              };
            console.log('params ' +JSON.stringify(params) + 'TYPEOF ' + typeof(params));
            getAllData({selectedFieldAndObject : params})
                .then(result => {
                    let allrecords = [];
                    console.log('RESULT..: ' + result);
                    for(let i = 0; i < result.length; i++)
                    {
                        let rowData = result[i];
                        let row = rowData;
                        row.Id = rowData.Id;
                        for(let col in this.fieldsForColumns){
                            if(col.fieldName != 'Id'){
                                row[col.fieldName] = rowData[col.fieldName];
                            }
                        }
                        allrecords.push(row);
                    }
                    this.objectData = allrecords;
                })
                .catch(error => {
                    window.alert('In CATCH BLOCK ' + JSON.stringify(error));
                })
           }
           this.iscolumnWindow = false;
        }
    }