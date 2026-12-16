import { LightningElement } from 'lwc';

export default class LwcProgressBarAction extends LightningElement 
{
    progress = 0;
    isProgressing = false;
 
    get computedLabel() {
        return this.isProgressing ? 'Stop' : 'Start';
    }
 
    actionToggleBar() {
        if (this.isProgressing) {
            // progress bar stop
            this.isProgressing = false;
            clearInterval(this._interval);
        } else {
            // progress bar start
            this.isProgressing = true;            
            this._interval = setInterval(() => {
                this.progress = this.progress === 100 ? 0 : this.progress + 1;
            }, 200);
        }
    }
 
    disconnectedCallback() {
        // the component gets disconnected       
        clearInterval(this._interval);
    }
}