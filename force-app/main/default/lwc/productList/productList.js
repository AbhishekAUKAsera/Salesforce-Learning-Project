import { LightningElement, wire } from "lwc";
import getProductsWithoutParams from "@salesforce/apex/ProductController.getProductsWithoutParams";
import { NavigationMixin } from "lightning/navigation";
export default class ProductList extends NavigationMixin(LightningElement) {
  products;
  error;
  @wire(getProductsWithoutParams)
  wiredProducts({ error, data }) {
    if (data) {
      this.products = data;
      console.log("PRODUCTS " + JSON.stringify(this.products));
      this.error = undefined;
    } else if (error) {
      this.error = error.body.message;
      this.products = undefined;
    }
  }
  handleViewDetails(event) {
    const productId = event.target.dataset.id;
    console.log("ID of Product object Record using dataset " + productId);
    this[NavigationMixin.Navigate]({
      type: "standard__component",
      attributes: {
        componentName: "c__productDetails"
      },
      state: {
        c__productId: productId
      }
    });
  }
}