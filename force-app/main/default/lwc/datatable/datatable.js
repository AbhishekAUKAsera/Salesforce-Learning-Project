import { LightningElement, track, api } from 'lwc';

export default class Datatable extends LightningElement {
    @track state = {};
    
    @api 
    get rows() {
        return this.state.rows;
    }
    
     
    set rows(value) {
        this.state.rows = value;
        
        // Check to see if the rows have 
        // been marked as selected.
        if (this.state.selectedRows && !this.selectedRowsSet) {
            this.markSelectedRows();
            this.selectedRowsSet = true;
        }     
    }
    
    @api 
    set selectedRows(value) {
        this.state.selectedRows = value;
        
        // If rows haven’t been set,
        // then we can't mark anything
        // as selected. 
        if (!this.state.rows) {
            this.selectedRowsSet = false;
            return;
        }
        
        this.markSelectedRows();
    }
    
     
    get selectedRows() {
         return this.state.selectedRows;
    }
    
    markSelectedRows() {
        // Mark selected rows.
    }
}