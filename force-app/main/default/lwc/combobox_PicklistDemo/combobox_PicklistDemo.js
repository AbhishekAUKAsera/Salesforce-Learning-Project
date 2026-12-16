import { LightningElement,  track } from 'lwc';
import DisplayObjectsNames from '@salesforce/apex/DisplaySobjectsPicklistsFields.DisplayObjectsNames'
import DisplayPickListFields from '@salesforce/apex/DisplaySobjectsPicklistsFields.DisplayPickListFields';
import getPicklistFieldValues from '@salesforce/apex/DisplaySobjectsPicklistsFields.getPicklistFieldValues';
import CreateATValidationsRecord from '@salesforce/apex/DisplaySobjectsPicklistsFields.CreateATValidationsRecord';

export default class Combobox_PicklistDemo extends LightningElement 
{
    @track objectSelected;
    @track AllObjects=[];
    @track AllFields = [];
    @track FieldSelected;
    @track PicklistFieldValues = [];
    @track picklistFieldsListofMap = [];
    @track AllFieldsMap;
    @track ReferenceFieldsListofMap = [];
    @track NonReferenceFieldsListofMap = [];
    @track htmlres = false;
    @track labelList=[];
    @track SelectedCheckedElement=[];
    @track storeAtValidationrecord=[];
    @track Picklistfieldinobjectstate;
    @track SelectedPicklistFieldValueSelected;

  /*  @wire(DisplayObjectsNames)
    objectName; */

    connectedCallback()
    {
        DisplayObjectsNames()
            .then((result) => {
                this.AllObjects = result;
                console.log(' this.AllObjects ' +  JSON.stringify(this.AllObjects));
            })
            .catch((error) => {
                console.log('value in error calling Imperatively..: ' + error);
            });
    }
    
    SelectingObject(event)
    {       
        this.objectSelected = event.target.value;
        console.log('OBJECT SELECTED FROM SelectingObject METHOD IN JS : ' + this.objectSelected);
        this.htmlres = true;

        DisplayPickListFields({SobjectName : this.objectSelected})
            .then((result) => {
                this.AllFieldsMap = result; //Map<String, List<Map<String, String>>>
                console.log('AllFieldsMap..: ' + JSON.stringify(this.AllFieldsMap));
                this.picklistFieldsListofMap = this.AllFieldsMap['Picklist'];
                this.ReferenceFieldsListofMap = this.AllFieldsMap['Reference'];
                this.NonReferenceFieldsListofMap = this.AllFieldsMap['NonReference'];
                console.log('this.picklistFieldsListofMap..: ' + JSON.stringify(this.picklistFieldsListofMap));   
                console.log('this.ReferenceFieldsListofMap..: ' + JSON.stringify(this.ReferenceFieldsListofMap));
                console.log('this.NonReferenceFieldsListofMap..: ' + JSON.stringify(this.NonReferenceFieldsListofMap)); 

                for(var i = 0; i < this.picklistFieldsListofMap.length; i++)
                {
                    console.log('MAPCOLLECTION: ' + JSON.stringify(this.picklistFieldsListofMap[i]));
                    console.log('PICKLISTFIELDLABEL: ' + this.picklistFieldsListofMap[i].label);
                    console.log('PICKLISTFIELDVALUE: ' + this.picklistFieldsListofMap[i].value);
                    this.labelList = this.picklistFieldsListofMap[i].label;
                }
                for(var j = 0; j < this.ReferenceFieldsListofMap.length; j++)
                {
                    console.log('MAPCOLLECTION: ' + JSON.stringify(this.ReferenceFieldsListofMap[j]));
                    console.log('REFERENCEFIELDLABEL: ' + this.ReferenceFieldsListofMap[j].label);
                    console.log('REFERENCEFIELDVALUE: ' + this.ReferenceFieldsListofMap[j].value);
                }
                for(var k = 0; k < this.NonReferenceFieldsListofMap.length; k++)
                {
                    console.log('MAPCOLLECTION: ' + JSON.stringify(this.NonReferenceFieldsListofMap[k]));
                    console.log('NONREFERENCELABEL: ' + this.NonReferenceFieldsListofMap[k].label);
                    console.log('NONREFERENCEVALUE: ' + this.NonReferenceFieldsListofMap[k].value);
                }

            })
            .catch((error) => {
                console.log('error..: ' +error);
                console.log('You are in catch block of SelectingObject Method');
            });
    }
    SelectedPickListFieldValues(event)
    {
        this.FieldSelected = event.target.value;
        console.log(typeof(this.FieldSelected));
        console.log('this.FieldSelected .. : ' + this.FieldSelected); 
        this.htmlres = true;
        
        getPicklistFieldValues({ObjectName : this.objectSelected , strPicklistField : this.FieldSelected})
            .then((result) => {
                this.PicklistFieldValues = result;
                console.log('this.PicklistFieldValues..: ' + this.PicklistFieldValues); 
                for(let i = 0; i < this.PicklistFieldValues.length; i++)
                {
                    Picklistfieldinobjectstate = this.PicklistFieldValues[i].value;
                    console.log('Picklistfieldinobjectstate' + this.PicklistFieldValues[i].value);
                }
            })
            .catch((error) => {
                console.log('you are in the catch block of the SelectedPickListFieldValues method..'  );
            });
    }
    handleRefElementChange(event)
    {
        this.SelectedCheckedElement.push(event.target.name);
        console.log('SelectedCheckedElement..: ' + this.SelectedCheckedElement);
    }

    selectedPicklistSelectedValue(event)
    {
        this.SelectedPicklistFieldValueSelected = event.target.value;
        console.log(' this.SelectedPicklistFieldValueSelected..: ' +  this.SelectedPicklistFieldValueSelected);
    }

    SaveButtonFunctionality()
    {
        CreateATValidationsRecord({ObjectName:this.objectSelected, FieldsSelected:this.SelectedCheckedElement, PicklistFieldName:this.FieldSelected, picklistfieldvalue: this.SelectedPicklistFieldValueSelected})
        .then((result) =>{ 
            console.log('then block'); 
            console.log('ObjectName..: ' + this.objectSelected);
            console.log('FieldsSelected..: ' + this.SelectedCheckedElement);  
            console.log('PicklistFieldName..: ' + this.FieldSelected); 
            console.log('picklistfieldvalues..: ' + this.SelectedPicklistFieldValueSelected);       
          })
          .catch(error=>{
            console.log('catch block'); 
          });
        
    }
    
}