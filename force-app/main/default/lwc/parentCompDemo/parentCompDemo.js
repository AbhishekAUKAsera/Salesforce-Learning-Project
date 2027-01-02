import { LightningElement } from 'lwc';

export default class ParentCompDemo extends LightningElement {
    handlechildevent(event){
        const childcompname = event.detail.childCompName;
        const childCompDescription = event.detail.childCompDescription;

        window.alert('child comp Name :: ' + childcompname);
        window.alert('child comp Description :: ' + childCompDescription);

        console.log('AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA');
        console.log('BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB');


    }
}