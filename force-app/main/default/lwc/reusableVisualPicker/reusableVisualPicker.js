import { LightningElement, track} from 'lwc';

export default class ReusableVisualPicker extends LightningElement {
    @track plansListForSingleSelect = [
        {
            id: 1,
            name : 'Lightning Professional', 
            amount: '$30', 
            helptext: 'Complete service CRM for teams of any size',
            amountinfo: 'USD/user/month *',
            selected: false
        },
        {
            id: 2,
            name : 'Lightning Enterprise', 
            amount: '$150', 
            helptext: 'Everything you need to take support to the next level',
            amountinfo: 'USD/user/month *',
            selected: false
        }
    ];
    @track plansListForMultiSelect = [
        {
            id: 1,
            name : 'Lightning Professional', 
            amount: '$30', 
            helptext: 'Complete service CRM for teams of any size',
            amountinfo: 'USD/user/month *',
            selected: false
        },
        {
            id: 2,
            name : 'Lightning Enterprise', 
            amount: '$150', 
            helptext: 'Everything you need to take support to the next level',
            amountinfo: 'USD/user/month *',
            selected: false
        }
    ];
    handleSelectMulti(event){
        console.log('event.detail.id in Multi Select ' + event.detail.id);
        console.log('event.detail.value in Multi Select ' + event.detail.value);
        this.plansListForMultiSelect.forEach(element => {
            if(element.id == event.detail.id){
                element.selected = event.detail.value;
            }
        });        
    }

    handleSelectSingle(event){
        console.log('event.detail.id in Single Select ' + event.detail.id);
        console.log('event.detail.value in Single Select ' + event.detail.value);
        this.plansListForSingleSelect.forEach(element => {
            if(element.id == event.detail.id){
                element.selected = event.detail.value;
            }else{
                element.selected = false;
            }
        });        
    }
}