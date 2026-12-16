import { LightningElement } from 'lwc';

export default class DemoComponent extends LightningElement {
    NavigateToUrl(){
        window.open('https://gemini.google.com/app?hl=en-IN');
    }
}