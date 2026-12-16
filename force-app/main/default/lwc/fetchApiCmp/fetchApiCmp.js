import { LightningElement } from "lwc";

export default class FetchApiCmp extends LightningElement {
    data;
    error;
    /*
        Key Aspects of connectedCallback():
        Purpose: Ideal for initialization logic, such as setting default values, calling Apex methods, or subscribing to message channels.
        Timing: Executes after the component is inserted into the DOM but before rendering is complete.
        Execution Order: Parent components execute their connectedCallback before child components.
        Limitations: You cannot access child elements in this hook because they are not yet inserted.
        vs. @wire: connectedCallback runs before @wire services.

        As I see it, the original author was trying to warn about the fact that public properties can be updated after the connectedCallback is invoked. The connectedCallback is invoked only one time with the initial properties passed to the component. If a component derives its internal state from the properties, it's better to write this logic in a setter than in connectedCallback
    */
    async connectedCallback() {
        try{
            const response = await fetch('https://jsonplaceholder.typicode.com/posts');
            if(!response.ok){
                throw new Error('Network response was not ok');
            }
            this.data = await response.json();
            this.error = undefined;
            console.log('Response data is ' + JSON.stringify(this.data));
        }catch(error){
            this.error = error.message;
            this.data = undefined;
            console.log('Error is' + error);
        }
    }
}