import { createElement } from 'lwc';
import ContactCard from 'c/contactCard';

// Mock the wire adapter to return deterministic data
const mockGetContacts = require('c/contactService');
jest.mock('c/contactService', () => ({
    getContacts: jest.fn()
}));

describe('c-contact-card', () => {
    afterEach(() => {
        jest.clearAllMocks();
        document.body.innerHTML = '';
    });

    test('renders card with default title', () => {
        const element = createElement('c-contact-card', { is: ContactCard });
        document.body.appendChild(element);

        const card = element.shadowRoot.querySelector('lightning-card');
        expect(card).not.toBeNull();
        expect(card.title).toBe('Contact Directory');
    });

    test('filters contacts by search keyword', () => {
        const element = createElement('c-contact-card', { is: ContactCard });
        document.body.appendChild(element);

        // Simulate wire data
        element.contacts = [
            { id: '1', name: 'Alice Smith', email: 'alice@example.com', phone: '555-0101', account: 'Acme' },
            { id: '2', name: 'Bob Jones', email: 'bob@example.com', phone: '555-0102', account: 'Globex' }
        ];

        const input = element.shadowRoot.querySelector('lightning-input');
        input.value = 'Alice';
        input.dispatchEvent(new CustomEvent('change', { detail: { value: 'Alice' } }));

        return Promise.resolve().then(() => {
            const rows = element.shadowRoot.querySelectorAll('lightning-datatable');
            // filteredContacts should contain only Alice
            expect(element.filteredContacts.length).toBe(1);
            expect(element.filteredContacts[0].name).toBe('Alice Smith');
        });
    });

    test('dispatches contactedit event on edit', () => {
        const element = createElement('c-contact-card', { is: ContactCard });
        document.body.appendChild(element);

        const handler = jest.fn();
        element.addEventListener('contactedit', handler);

        element.selectedContact = { id: '123', name: 'Test User' };
        const editBtn = element.shadowRoot.querySelector('lightning-button[variant="outline"]');
        editBtn.click();

        expect(handler).toHaveBeenCalled();
        expect(handler.mock.calls[0][0].detail.contactId).toBe('123');
    });
});
