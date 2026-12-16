import { LightningElement } from 'lwc';
import SVG_LOGO from '@salesforce/resourceUrl/Logo';
	
import IMAGES from "@salesforce/resourceUrl/TinifiedImage";

export default class SVGResource2 extends LightningElement 
{
    svgURL = `${SVG_LOGO}#logo`;
    torontoImage = IMAGES + '\static_images\images\Nature Wonder.jpg';
}