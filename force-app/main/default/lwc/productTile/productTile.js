import { LightningElement, api } from "lwc";

/**
 * A presentation component to display a Product2 sObject. The provided
 * Product2 data must contain all fields used by this component.
 */
export default class ProductTile extends LightningElement {
  /** Whether the tile is draggable. */
  @api draggable;

  _product;
  /** Product2 field values to display. */
  pictureUrl;
  name;
  productCode;

  @api
  get product() {
    console.log(
      "this._product in productTile in get Product()" +
        JSON.stringify(this._product)
    );
    return this._product;
  }
  set product(value) {
    console.log(
      "The Value of PRoduct in setter of PRoduct Tile " + JSON.stringify(value)
    );
    this._product = value;
    this.pictureUrl = value.DisplayUrl;
    this.name = value.Name;
    this.productCode = value.ProductCode;
    console.log(
      "this._product in productTile in set Product()" +
        JSON.stringify(this._product)
    );
  }

  handleClick() {
    console.log("FIRING SELECTED EVENT");
    console.log("this.product.Id " + this.product.Id);
    console.log("this._product.Id " + this._product.Id);
    const selectedEvent = new CustomEvent("selected", {
      detail: this.product.Id
    });
    this.dispatchEvent(selectedEvent);
  }

  handleDragStart(event) {
    event.dataTransfer.setData("product", JSON.stringify(this.product));
  }
}