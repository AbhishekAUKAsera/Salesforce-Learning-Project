import { LightningElement } from 'lwc';

export default class LWCDynamicCSS extends LightningElement 
{
    isColorfull = false;
 
    /**
     * Getter for the css property
     */
    get divBackground() {
       return this.isColorfull ? "slds-card backgroundColor" : "slds-card backgroundNoColor";
    }
   
    handleClick(){
      this.isColorfull = !this.isColorfull;
    }
}