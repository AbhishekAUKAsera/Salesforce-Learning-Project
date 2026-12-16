import { LightningElement, api} from 'lwc';

export default class DesignAttributeLWC extends LightningElement 
{
    @api firstName = 'ABHI';
    @api strTitle = 'Welcome in Salesforce';
    @api showImage=false;
    @api imgUrl = '';
}