import { getRecords } from 'lightning/uiRecordApi'; // placeholder import pattern

/**
 * contactService.js
 * 
 * Service module that wraps Apex calls so the LWC wire adapter
 * (@wire(getContacts)) can fetch contact data from the server.
 * 
 * In a real org, wire adapters are usually imported directly from
 * Apex via @wire(getContacts). This module pattern is shown here
 * to demonstrate service-layer separation and mockability in tests.
 */
export const getContacts = {
    // This object shape is used by @wire(getContacts) in contactCard.js.
    // The actual Apex invocation happens through the generated Apex
    // wire adapter when imported from 'c/contactController'.
};
