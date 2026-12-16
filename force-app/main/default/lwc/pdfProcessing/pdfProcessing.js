import { LightningElement } from 'lwc';

export default class PdfProcessing extends LightningElement 
{
    handlePDF(){
    	window.print();
	}
}