import { LightningElement, track, wire} from 'lwc';
import getObjects from '@salesforce/apex/FieldExplorerController.getObjects';
import getFields from '@salesforce/apex/FieldExplorerController.getFields';
import getObjectAccess from '@salesforce/apex/FieldExplorerController.getObjectAccess';
import getFieldsAccess from '@salesforce/apex/FieldExplorerController.getFieldsAccess';
import getOrgUsers from '@salesforce/apex/FieldExplorerController.getOrgUsers';

const columnsDefs = [
    {
        label: 'EntityDefinitionId',
        fieldName: 'EntityDefinitionId',
        type: 'text',
        sortable: true
    },
    {
        label: 'FieldDefinitionId',
        fieldName: 'FieldDefinitionId',
        type: 'text',
        sortable: true
    },

    {
        label: 'FieldName',
        fieldName: 'FieldName',
        type: 'text',
        sortable: true
    },
    {
        label: 'IsAccessible',
        fieldName: 'IsAccessible',
        type: 'boolean',
        sortable: true
    },
    {
        label: 'IsUpdatable',
        fieldName: 'IsUpdatable',
        type: 'boolean',
        sortable: true
    },
    {
        label: 'IsCreatable',
        fieldName: 'IsCreatable',
        type: 'boolean',
        sortable: true
    }
];

export default class FieldAccessExplorer extends LightningElement {
    @track objects = [];
    @track fields = [];
    @track users = [];

    @track field='';
    @track objName='';
    @track user='';
    @track data;
    @track columns = columnsDefs;
    connectedCallback()
    {
        getOrgUsers()
        .then(result => {
            this.dataArray = result;
            let tempArray = [];
            this.dataArray.forEach(function (element) {
                var option=
                {
                    label:element.Name,
                    value:element.Id
                };
                tempArray.push(option);
            });
            this.users=tempArray;
            console.log(this.users);
        })
        .catch(error => {
            this.error = error;
        });
    }
    @wire(getObjects)
    wiredMethod({ error, data }) {
        if (data) {
            this.dataArray = data;
            let tempArray = [];
            this.dataArray.forEach(function (element) {
                var option=
                {
                    label:element,
                    value:element
                };
                tempArray.push(option);
            });
            this.objects=tempArray;
        } else if (error) {
            this.error = error;
        }
    } 
    
    handleObjectChange(event)
    {   
        const selectedOption = event.detail.value;  
        this.objName=selectedOption;
        getFields({ objectName: selectedOption})
        .then(result => {
            this.dataArray = result;
            let tempArray = [];
            let option=
                {
                    label:'Please Select',
                    value:''
                };
            tempArray.push(option);
            this.dataArray.forEach(function (element) {
                option=
                {
                    label:element.Label,
                    value:element.Name
                };
                tempArray.push(option);
            });
            this.fields=tempArray;
        })
        .catch(error => {
            this.error = error;
        });
    }
    handleFieldChange(event){
        const selectedOption = event.detail.value;  
        this.field=selectedOption;
    }
    handleUserChange(event){
        const selectedOption = event.detail.value;  
        this.user=selectedOption;
    }
    handleClick(){       
        if(this.field==='')
        {
            getObjectAccess({ objectName: this.objName,userId:this.user})
            .then(result => {
                this.data=result;
            })
            .catch(error => {
                console.log('Error'+ JSON.stringify(error));
                this.error = error;
            });
        }
        else
        {
            getFieldsAccess({ objectName: this.objName,fieldName:this.field,userId:this.user})
            .then(result => {
                this.data=result;
            })
            .catch(error => {
                console.log('Error'+ JSON.stringify(error));
                this.error = error;
            });
        }
    }
}