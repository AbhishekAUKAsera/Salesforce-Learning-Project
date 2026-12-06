import { LightningElement, api, track, wire } from 'lwc';
import { getContacts } from 'c/contactController'; // Apex controller method
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { NavigationMixin } from 'lightning/navigation';

/**
 * contactCard - Lightning Web Component
 * 
 * Demonstrates core LWC concepts:
 *   - @api  : public properties & methods (exposed to parent/container)
 *   - @track: private reactive properties
 *   - @wire : reactive data service (Apex / UI API)
 *   - CustomEvent : component-to-component communication
 *   - NavigationMixin : standard page navigation
 *   - ShowToastEvent  : user notifications
 */
export default class ContactCard extends NavigationMixin(LightningElement) {

    /* ------------------------------------------------------------------ */
    /* Public API properties (exposed to parent components / App Builder) */
    /* ------------------------------------------------------------------ */

    /** Title displayed in the card header. Defaults to "Contact Directory". */
    @api cardTitle = 'Contact Directory';

    /** Icon name for the card header (SLDS icon). */
    @api iconName = 'standard:contact';

    /* ------------------------------------------------------------------ */
    /* Private tracked (reactive) state                                   */
    /* ------------------------------------------------------------------ */

    @track contacts = [];        // Full contact list retrieved from server
    @track searchKeyword = '';   // Current search/filter text
    @track selectedContact = null; // Currently selected contact (detail view)
    @track selectedRows = [];    // Selected rows in the datatable
    @track error = null;         // Error message from wire service

    /* ------------------------------------------------------------------ */
    /* Data table column definitions                                      */
    /* ------------------------------------------------------------------ */

    columns = [
        { label: 'Name', fieldName: 'name', type: 'text', sortable: true },
        { label: 'Email', fieldName: 'email', type: 'email', sortable: true },
        { label: 'Phone', fieldName: 'phone', type: 'phone', sortable: true },
        { label: 'Account', fieldName: 'account', type: 'text' },
        {
            type: 'action',
            typeAttributes: {
                rowActions: [
                    { label: 'Edit', name: 'edit', iconName: 'utility:edit' },
                    { label: 'Delete', name: 'delete', iconName: 'utility:delete' }
                ]
            }
        }
    ];

    /* ------------------------------------------------------------------ */
    /* Getters                                                            */
    /* ------------------------------------------------------------------ */

    /**
     * filteredContacts - returns the contact list filtered by searchKeyword.
     * Re-evaluates automatically when contacts or searchKeyword changes.
     */
    get filteredContacts() {
        if (!this.searchKeyword) {
            return this.contacts;
        }

        const keyword = this.searchKeyword.toLowerCase();
        return this.contacts.filter((contact) =>
            contact.name.toLowerCase().includes(keyword) ||
            contact.email.toLowerCase().includes(keyword) ||
            contact.phone.includes(keyword) ||
            contact.account.toLowerCase().includes(keyword)
        );
    }

    /* ------------------------------------------------------------------ */
    /* Wire service - load contacts from Apex                             */
    /* ------------------------------------------------------------------ */

    @wire(getContacts)
    wiredContacts({ error, data }) {
        if (data) {
            this.contacts = data;
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.contacts = [];
            this.showToast('Error loading contacts', 'error');
        }
    }

    /* ------------------------------------------------------------------ */
    /* Event handlers                                                     */
    /* ------------------------------------------------------------------ */

    handleSearchChange(event) {
        this.searchKeyword = event.target.value;
    }

    handleNewContact() {
        // Navigate to a new record page (example using NavigationMixin)
        this[NavigationMixin.Navigate]({
            type: 'standard__objectPage',
            attributes: {
                objectApiName: 'Contact',
                actionName: 'new'
            }
        });
    }

    handleRowSelect(event) {
        const selectedRows = event.detail.selectedRows;
        this.selectedRows = selectedRows;

        if (selectedRows && selectedRows.length > 0) {
            this.selectedContact = { ...selectedRows[0] };
        } else {
            this.selectedContact = null;
        }
    }

    handleEditContact() {
        if (!this.selectedContact) return;

        // Fire a custom event so a parent component can handle the edit
        const editEvent = new CustomEvent('contactedit', {
            detail: { contactId: this.selectedContact.id },
            bubbles: true,
            composed: true
        });
        this.dispatchEvent(editEvent);
    }

    handleDeleteContact() {
        if (!this.selectedContact) return;

        if (window.confirm(`Delete contact "${this.selectedContact.name}"?`)) {
            const deleteEvent = new CustomEvent('contactdelete', {
                detail: { contactId: this.selectedContact.id },
                bubbles: true,
                composed: true
            });
            this.dispatchEvent(deleteEvent);
            this.selectedContact = null;
            this.selectedRows = [];
        }
    }

    /* ------------------------------------------------------------------ */
    /* Public API methods (callable from parent / container)              */
    /* ------------------------------------------------------------------ */

    /**
     * refreshContacts - reloads the contact list from the server.
     * Can be invoked by a parent component via template ref.
     */
    @api
    refreshContacts() {
        this.selectedContact = null;
        this.selectedRows = [];
        // Re-trigger the wire adapter by refreshing the component
        this.requestRefresh();
    }

    /* ------------------------------------------------------------------ */
    /* Helpers                                                            */
    /* ------------------------------------------------------------------ */

    showToast(message, variant = 'info') {
        const evt = new ShowToastEvent({
            title: this.cardTitle,
            message,
            variant,
            mode: 'dismissable'
        });
        this.dispatchEvent(evt);
    }
}
