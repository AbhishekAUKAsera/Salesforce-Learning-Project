import { LightningElement, wire} from 'lwc';
import { CurrentPageReference } from 'lightning/navigation';
import getProductById from '@salesforce/apex/ProductController.getProductById';
export default class ProductDetails extends LightningElement {
    productId;
    product2;
    error;

    @wire(CurrentPageReference)
    getStateParameters(currentPageReference){
        if(currentPageReference){
            this.productId = currentPageReference.state.c__productId;
            console.log('Getting Id From product List in Product details ' + JSON.stringify(this.productId));
        }
    }
    @wire(getProductById, {productId : '$productId'})
    wiredProduct({error, data}){
        if(data){
            this.product2 = data;
            this.error = undefined;
        }else if(error){
            this.error = error.body.message;
            this.product2 = undefined;
        }
    }
}