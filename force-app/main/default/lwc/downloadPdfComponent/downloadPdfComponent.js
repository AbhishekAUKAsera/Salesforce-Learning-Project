import { LightningElement } from 'lwc';

export default class DownloadPdfComponent extends LightningElement {
    handlePDF(){
    	window.print();
	}
}