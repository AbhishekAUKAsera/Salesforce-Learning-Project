import { LightningElement, track } from 'lwc';

export default class LwcIframe extends LightningElement {
    @track height = '900px';
    @track referrerPolicy = 'no-referrer';
    @track sandbox = '';
    @track url = 'https://techdicer.com/';
    //@track url = 'https://www.educba.com/';
    @track width = '100%';
}