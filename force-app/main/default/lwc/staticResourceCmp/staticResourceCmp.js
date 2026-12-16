import { LightningElement } from 'lwc';
import SalesforceMickeyClientSideLogo from '@salesforce/resourceUrl/SalesforceMickeyClientSideLogo';
import GundaLogo from '@salesforce/resourceUrl/GundaLogo';
import MickeyMouseWithSalesforce from '@salesforce/resourceUrl/MickeyMouseLogo';
import { loadStyle } from 'lightning/platformResourceLoader';
import MY_CUSTOM_STYLES  from '@salesforce/resourceUrl/myCustomStyles';

export default class StaticResourceCmp extends LightningElement {
    imageUrl =  SalesforceMickeyClientSideLogo;
    imageUrl1 = GundaLogo;
    imageUrl2 = MickeyMouseWithSalesforce;

    connectedCallback(){
        loadStyle(this, MY_CUSTOM_STYLES)
          .then(() => {
            console.log('Custom CSS loaded Successfully');
          })
          .catch(error => {
            console.error('Error Loading Custom CSS: ', error);
          });
    }
}