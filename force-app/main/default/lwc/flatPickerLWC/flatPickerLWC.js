import {LightningElement, track} from 'lwc';
import flatpick from '@salesforce/resourceUrl/flatpickr';
import { loadScript, loadStyle } from 'lightning/platformResourceLoader';

var flatpickdp ={};

export default class FlatPickerLWC extends LightningElement 
{
    datepickerInitialized = false;

    renderedCallback(){
        if(this.datepickerInitialized){
            return;
        }
        this.datepickerInitialized = true;
        Promise.all([
            loadScript(this, flatpick + '/flatpickr.js'),
            loadStyle(this,flatpick + '/flatpickr.min.css')
        ]).then(() => {
            this.initDatepicker();
        })
        .catch(error => {
            console.log({message: 'Error onloading',error});
        });
    }
    initDatepicker(){
        let self = this;
        const dpDiv = this.template.querySelector('lightning-input.flatpickr');
        flatpickdp =  flatpickr(dpDiv,{
            inline:false,
            minDate: "today",
            mode: "range",
            onChange: function(selectedDates, dateStr, instance) {
                self.getDateVal(dateStr);
                console.log('selectedDates in onchange ' + selectedDates);
                console.log('dateStr in onchange' + dateStr);
            },
            onOpen: [
                function(selectedDates, dateStr, instance){
                    console.log('selectedDates in onOpen ' + selectedDates);
                    console.log('dateStr in onOpen ' + dateStr);
                },
                function(selectedDates, dateStr, instance){
                    console.log('selectedDates in onOpen1 ' + selectedDates);
                    console.log('dateStr in onOpen1 ' + dateStr);
                }
            ],
             
            onClose: function(selectedDates, dateStr, instance){
                console.log('selectedDates in onClose ' + selectedDates);
                    console.log('dateStr in onClose ' + dateStr);
            }
        });
    }
 
    openDatePicker(){
        flatpickdp.open();
    }
  
    getDateVal(dateStr){
        console.log(dateStr);
    }
}