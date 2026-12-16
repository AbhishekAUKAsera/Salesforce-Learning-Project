import { LightningElement, api} from 'lwc';

export default class LwcCmp extends LightningElement 
{
    @api msg = 'LWC';
    strRecordId = '0015g00000evJGfAAM';
    arrayFields = ['Name', 'AccountNumber', 'Phone', 'Type', 'Website'];

    userSaysHi() {
		// eslint-disable-next-line no-alert
		//alert("Hi, Aura!");
	}
}