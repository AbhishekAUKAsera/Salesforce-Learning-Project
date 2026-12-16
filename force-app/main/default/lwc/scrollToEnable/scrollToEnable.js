import { LightningElement } from "lwc";

export default class ScrollToEnable extends LightningElement {
    isDisabled = true;

    renderedCallback() {
        this.template.querySelector('[data-id="containerDiv"]').addEventListener("scroll", this.myFunction);
    }
    disconnectedCallback() {
        this.template
          .querySelector('[data-id="containerDiv"]')
          .removeEventListener("scroll", this.myFunction);
    }
    myFunction = () => {
        let divObj = this.template.querySelector('[data-id="containerDiv"]');
        console.log('divObj ' + divObj);
        console.log(' divObj.scrollTop ' +  divObj.scrollTop);
        let clientScrollMinValue = divObj.scrollTop - 5;
        console.log('clientScrollMinValue ' + clientScrollMinValue);
        let clientScrollMaxValue = divObj.scrollTop + 5;
        console.log('clientScrollMaxValue ' + clientScrollMaxValue);
        console.log('divObj.clientHeight ' + divObj.clientHeight);
        console.log('divObj.scrollHeight ' + divObj.scrollHeight);
        let targetValue = divObj.scrollHeight - divObj.clientHeight;
        console.log('targetValue ' + targetValue);
        if (targetValue >= clientScrollMinValue && targetValue <= clientScrollMaxValue) {
            this.isDisabled = false;
        }
    };
}