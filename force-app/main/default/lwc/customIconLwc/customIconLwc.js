import { LightningElement } from 'lwc';
import cloud from '@salesforce/resourceUrl/cloud';
export default class CustomIconLwc extends LightningElement {
    cloudIcon = cloud + '#cloud';
}