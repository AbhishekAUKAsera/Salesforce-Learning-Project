import { LightningElement, wire, api, track} from 'lwc';
import DisplayObjectsNames from '@salesforce/apex/DisplaySobjects.DisplayObjectsNames';
import getSobjectFields from '@salesforce/apex/DisplaySobjects.getSobjectFields';
import PrepareQuery from '@salesforce/apex/DisplaySobjects.PrepareQuery';
import fetchRecordsFromQuery from '@salesforce/apex/DisplaySobjects.fetchRecordsFromQuery';


export default class Combobox extends LightningElement 
{
    @track FieldsforColumns = [];
    @track allSelectedField = [];
    selectedLabel;
    @track selectedValue=[];
    objectname;
    query;
    fields=[];
    error;
    @api RecordsFetched = [];
    @track columnArrays = [];
    @api objectData = [];

    @wire(DisplayObjectsNames)
    ObjectNames;


    getfields(event)
    {
        this.objectname = event.detail.value;
        getSobjectFields({SobjectName : this.objectname})
            .then((result) => {
                this.fields = result;
                this.error = undefined;
            })
            .catch((error) => {
                this.error = error;
                this.fields = undefined;
            });
    }

    getSelectedFields(event)
    {
        const valueSelected = event.target.value;
        this.selectedValue = valueSelected;
        const selectedFields = this.selectedValue;
        const addfields = [];
        const fieldAPI = [];
        for(let i = 0;  i < selectedFields.length; i++){
            for(let key in this.fields){
                if(this.fields[key].value === selectedFields[i]){
                    addfields.push({
                        label : this.fields[key].label,
                        fieldName : this.fields[key].value
                    });
                    fieldAPI.push(this.fields[key].value);
                }
            }
        }
        this.FieldsforColumns = addfields;
        this.columnArrays = fieldAPI;
        console.log('this.FieldsforColumns..: ' + this.FieldsforColumns);
        PrepareQuery({ SelectedFieldLabel: this.selectedValue, SelectedObjectName : this.objectname})
        .then((result) => {
            this.query = result;
        })
        .catch((error) => {
            this.error = error;
        });
      /*  const valueSelected = event.target.value;
        this.allSelectedField = valueSelected; */
    }
    handleLoad()
    {
        fetchRecordsFromQuery({query : this.query})
         .then(result => {
             console.log('result' + result);
             this.RecordsFetched = result;
             //this.RecordsFetched = JSON.stringify(this.RecordsFetched);
             console.log('this.RecordsFetched AFTER USING JSON.Stringify..: ' + this.RecordsFetched);
             let allrecords = [];
             for(let i = 0; i < this.RecordsFetched.length; i++)
             {
                 console.log('this.RecordsFetched.length..: ' + this.RecordsFetched.length);
                 console.log('RecordsFetched.length..: ' + RecordsFetched.length);
                 let rowData = this.RecordsFetched[i]; //its a map {"Id":"0015g00000TpsL7AAJ","Name":"Raju Ban gaya GentleMen Film Account"}
                 console.log('this.RecordsFetched[i]..: ' + this.RecordsFetched[i]);
                 console.log('rowData..: ' + rowData);
                 console.log('rowData.get(Id)..: ' + rowData.get('Id'));
                 console.log('rowData.get(name)..: ' + rowData.get('Name'));
                 let row = rowData;
                 console.log('row..: ' + row);
                 row.id = rowData.id;
                 console.log('row.id.: ' + row.id);
                 for(let col in this.FieldsforColumns)
                 {
                     if(col.fieldName != 'Id')
                     {
                         row[col.fieldName] = rowData[col.fieldName];
                     }
                 }
                 allrecords.push(row);
                 console.log('allrecords..: ' + allrecords);
             }
             this.objectData = allrecords;
             console.log('this.objectData..: ' + this.objectData);
            
          })
          .catch(error => {
              this.error = error;
              console.log('this.error..: ' + this.error);
          });
    }

    @api 
    get FieldsforColumns()
    {
        return FieldsforColumns ;
    }
    set FieldsforColumns(val)
    {
       
    }
       
}