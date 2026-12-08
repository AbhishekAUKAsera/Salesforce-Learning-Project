import { LightningElement } from 'lwc';

export default class FetchApiCmp extends LightningElement {

    data;
    error;

    async connectedCallback() {
        try {
            const response = await fetch('https://jsonplaceholder.typicode.com/posts');
            if (!response.ok) {
                throw new Error('Network response was not ok');
            }
            this.data = await response.json();
            this.error = undefined; // Clear any previous errors
            console.log('Data fetched successfully: ', this.data);
        } catch (error) {
            this.error = error.message;
            this.data = undefined; // Clear any previous data
            console.error('Error fetching data: ', this.error);
        }
    }
}