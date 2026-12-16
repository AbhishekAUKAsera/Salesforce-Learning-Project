// This component is very similar to the productTilelist LWC in the E-Bikes Sample app
// https://github.com/trailheadapps/ebikes-lwc

import { LightningElement, api, wire } from "lwc";

//Ligthning Message Service and message channels
import { publish, MessageContext } from "lightning/messageService";
import PRODUCT_SELECTED_MESSAGE from "@salesforce/messageChannel/ProductSelected__c";

// getProducts() method in ProductController Apex class
import getProducts from "@salesforce/apex/ProductController.getProducts";

export default class DisplayProducts extends LightningElement {
  @api searchBarIsVisible = false;
  @api tilesAreDraggable = false;

  pageNumber = 1;
  totalItemCount = 0;
  pageSize;
  filters = {};

  // Load context for Ligthning Messaging Service
  @wire(MessageContext) messageContext;

  handleSearchKeyChange(event) {
    this.filters = { searchKey: event.target.value.toLowerCase() };
    console.log('this.filters in handleSearchKeyChange(event) method: ' + JSON.stringify(this.filters));
    this.pageNumber = 1;
  }
  // Load the list of available products.
  @wire(getProducts, { filters: '$filters', PageNumber: '$pageNumber' })
  products;

  //Publish ProductSelected message
  handleProductSelected(event) {
    console.log('In handleProductSelected() in displayProducts: ' + JSON.stringify(event.detail));
    publish(this.messageContext, PRODUCT_SELECTED_MESSAGE, {
      productId: event.detail
    });
  }

  
  handlePreviousPage() {
    this.pageNumber = this.pageNumber - 1;
  }

  handleNextPage() {
    this.pageNumber = this.pageNumber + 1;
  }
}