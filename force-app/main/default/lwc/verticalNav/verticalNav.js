import { LightningElement, track} from 'lwc';

export default class VerticalNav extends LightningElement {
    @track selectedItem = 'profile';

    handleSelect(event){
        this.selectedItem = event.detail.name;
        console.log('SELECTED Item Name ' + JSON.stringify(this.selectedItem) + ' SELECTED ITEM LABEL ' + event.detail.label);
    }

    get isProfile(){
        return this.selectedItem === 'profile';
    }
    get isPayroll() {
        return this.selectedItem === 'payroll';
    }
    get isTickets() {
        return this.selectedItem === 'tickets';
    }
    get isStatus() {
        return this.selectedItem === 'status';
    }
}