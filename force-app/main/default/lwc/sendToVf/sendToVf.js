import { LightningElement } from 'lwc';

export default class SendToVf extends LightningElement {
    vfRoot = 'https://aufinancebank-dev-ed--c.vf.force.com';
    message = '';

    handleOnChange(event){
        this.message = event.target.value;
        console.log('Message Changed ' + this.message);
    }
    handleClick() {
        var vfWindow = this.template.querySelector("iframe").contentWindow;
        vfWindow.postMessage(this.message, this.vfRoot);
    }

}