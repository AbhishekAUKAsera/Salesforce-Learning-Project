import { LightningElement, track } from 'lwc';
import SceneryAgainImage from '@salesforce/resourceUrl/SceneryAgainImage';
import SceneryImage from '@salesforce/resourceUrl/SceneryImage';
import DrawAgainImage from '@salesforce/resourceUrl/DrawAgainImage';
import DrawImage from '@salesforce/resourceUrl/DrawImage';
export default class LwcStaticResourceImg extends LightningElement 
{
 
  @track  w3webSlider1 = SceneryAgainImage;
  @track w3webSlider2 = SceneryImage ;
  @track w3webSlider3 = DrawAgainImage;
  @track w3webSlider4 = DrawImage;
    
}