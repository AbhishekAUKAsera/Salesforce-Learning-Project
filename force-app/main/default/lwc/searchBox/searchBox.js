import { LightningElement, api, track } from "lwc";
import fetchRecords from "@salesforce/apex/SearchRecordsController.fetchRecords";

export default class SearchBox extends LightningElement {
  @track searchText = "";
  @track finalResult;
  @track options = [];
  @track recordSelected = true;  //false
  @track showSelectedAccountIcon = false;
  @track placeHolder;
  @track searchIconName='utility:search';
  @api objectName;
  @api searchField;
  @api optionField;
  @api searchChars;
  @api optionNumbers;
  @api iconName;
  @api alternativeText;
  @api createNew = "";
  error;

  connectedCallback(){
    this.placeHolder = "Search " + this.objectName + 's...';
  }

  fetchData(event) {
    this.searchText = event.target.value;
    console.log("SEARCHTEXT " + this.searchText);
    this.recordSelected = false;

    let wrapPara = {
      objectName: this.objectName,
      searchField: this.searchField,
      optionField: this.optionField,
      searchChars: this.searchChars,
      optionNumbers: this.optionNumbers,
      searchText: this.searchText
    };

    fetchRecords({ wrapper: wrapPara })
      .then((result) => {
        console.log("RESULT: " + JSON.stringify(result));
        this.finalResult = result;
        console.log("finalResult: " + JSON.stringify(this.finalResult));
      })
      .catch((error) => {
        console.log(error);
        this.error = error;
      });
  }
  selectItem(event) {
    let index = event.currentTarget.dataset.index;
    let accountRecordId = event.currentTarget.dataset.id;
    this.recordSelected = true;
    this.showSelectedAccountIcon = true;
    this.searchIconName='utility:close';
    this.searchText = this.finalResult[index].label;
    console.log("INDEX " + index);
    console.log("SELECTED ITEM " + JSON.stringify(this.finalResult[index]));
    console.log("SELECTED ITEM RECORD ID " + JSON.stringify(accountRecordId));

    //on click firing the custom event..
    const selectedEvent = new CustomEvent("select", {
      detail: this.finalResult[index]
    });
    this.dispatchEvent(selectedEvent);
  }
  alertplus() {
    console.log('PLUS clicked');
    const selectEvent = new CustomEvent("select", {
      detail: ""
    });
    this.dispatchEvent(selectEvent);
  }
  handleRemoveValue() {
    console.log("I am clicked");
    this.searchText = "";
    this.showSelectedAccountIcon = false;
    this.recordSelected = false;
    this.searchIconName='utility:search';
  }
  showPopUp(){
    this.recordSelected = false;
  }
}