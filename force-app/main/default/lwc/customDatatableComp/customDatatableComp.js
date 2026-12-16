import LightningDatatable from 'lightning/datatable';
import progressRing from './progressRing.html';

export default class CustomDatatableComp extends LightningDatatable {
    static customTypes = {
        proRing : {
            template : progressRing
        }
    }

    cols=[
        {
            label : 'Checklist Name', fieldName : 'Name'
        },
        {
            label : 'Checklist Type', fieldName : 'Checklist_Type__c'
        },
        {
            label : 'Health Indicator', fieldName : 'avgHealthScore', type: 'proRing'
        }
    ];
}