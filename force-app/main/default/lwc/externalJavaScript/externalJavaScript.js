import { LightningElement } from 'lwc';
import { loadStyle, loadScript } from 'lightning/platformResourceLoader';
import timeElements from '@salesforce/resourceUrl/timeElements';
import moment from '@salesforce/resourceUrl/moment';

export default class ExternalJavaScript extends LightningElement {

    isCmpInitialized = false;
  error;
  date;

  async renderedCallback() {
    if (this.isCmpInitialized) {
      return;
    }
    this.isCmpInitialized = true;

    try {
      await loadScript(this,  moment + '/moment.js').then(() => {
        this.initializeComponent();
      });
    } catch (error) {
      this.error = error;
    }
  }
  initializeComponent() {
    this.date = new Date();
  }
}