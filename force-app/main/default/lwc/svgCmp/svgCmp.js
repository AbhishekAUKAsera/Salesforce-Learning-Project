import { LightningElement } from 'lwc';
import SVG_LOGO from '@salesforce/resourceUrl/Logo';

export default class SvgCmp extends LightningElement {
    sampleSvg = `${SVG_LOGO}#idSvg`;
}