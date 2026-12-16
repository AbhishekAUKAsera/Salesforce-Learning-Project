import { LightningElement, api, track } from "lwc";
import fetchRecords from "@salesforce/apex/SearchRecordsController.fetchRecords";

export default class TestSlds extends LightningElement {
  @track searchText = "";
  @track classData =
    "slds-listbox__option-meta slds-listbox__option-meta_entity slds-text-body_small";
  @track finalResult;
  @track selectedTickedOptions = [];
  @track selectedValuesLabels = [];
  @track recordSelected = true; 
  @track showSelectedAccountIcon = false;
  @track searchIconName = "utility:close";
  @track style = "padding-left:-30px";
  @track wrapPara = {};
  @track labelAfterSelection;
  @track numberOfOptionsSelected;
  @track displayTick;
  @track count = 0;
  @track iconClass;

  @api placeHolder;
  @api objectName;
  @api searchField;
  @api optionField;
  @api searchChars;
  @api optionNumbers;
  @api iconName;
  @api alternativeText;
  @api createNew = "";
  @api topLabel;
  @api editSelected; //when we edit and selected value populated.
  @api selOption = { label: "sushi", value: "0015g00000xX5tpAAC" };
  error;

  fetchData(event) {
    this.selectedValuesLabels.length = 0;
    this.searchText = event.target.value;
    console.log("this.searchText " + this.searchText);
    this.selOption.label = this.searchText;
    console.log("this.selOption.label " + this.selOption.label);

    if (this.selOption.label != "") {
      this.searchIconName = "utility:close";
    } else {
      this.searchIconName = "utility:search";
    }
    this.recordSelected = false;

    this.wrapPara = {
      objectName: this.objectName,
      searchField: this.searchField,
      optionField: this.optionField,
      searchChars: this.searchChars,
      optionNumbers: this.optionNumbers,
      searchText: this.searchText
    };
    this.callingApex(this.wrapPara);
  }
  callingApex(planet) {
    fetchRecords({ wrapper: planet })
      .then((result) => {
        this.finalResult = result;
        console.log("FINAL RESULT: " + JSON.stringify(this.finalResult));
      })
      .catch((error) => {
        console.log(error);
        this.error = error;
      });
  }
  selectItem(event) {
    let index = event.currentTarget.dataset.index;
    let accountRecordId = event.currentTarget.dataset.id;
    this.classData =
      "slds-listbox__option-meta slds-listbox__option-meta_entity slds-text-body_small slds-listbox_vertical";
    this.showSelectedAccountIcon = true;
    this.style = "padding-left:30px";
    if (this.selOption.label != "") {
      this.searchIconName = "utility:close";
    } else {
      this.searchIconName = "utility:search";
    }
    this.finalResult[index].isSelected = !this.finalResult[index].isSelected;
    console.log("INDEX " + index);
    console.log("SELECTED ITEM " + JSON.stringify(this.finalResult[index]));

    if (this.finalResult[index].isSelected === true) {
      const obj = this.finalResult[index];
      this.selectedTickedOptions.push(obj);
      console.log(
        "this.selectedTickedOptions at PUSH 94: " +
          JSON.stringify(this.selectedTickedOptions)
      );
      this.displayTick = this.finalResult[index].isSelected;
      console.log("display Tick at 93 " + JSON.stringify(this.displayTick));

      for (let i = 0; i < this.selectedTickedOptions.length; i++) {
        if (!this.selectedValuesLabels.includes(this.selectedTickedOptions[i].label) &&
            this.selectedTickedOptions[i].isSelected === true) {
          this.selectedValuesLabels.push(this.selectedTickedOptions[i].label);
          console.log("this.selectedValuesLabels in IF at 109." + JSON.stringify(this.selectedValuesLabels));
          this.count = this.count + 1;
          console.log("this.count at 111 :" + this.count);
          this.selOption.label = this.count.toString() + " options Selected :" + this.selectedValuesLabels.join(",");
          console.log("this.selOption.label 113:" + this.selOption.label);
        }
      }
    }
    if (this.finalResult[index].isSelected === false && this.selectedValuesLabels.includes(this.finalResult[index].label)) {
      const x = this.selectedValuesLabels.splice(this.selectedValuesLabels.indexOf(this.finalResult[index].label), 1);
      this.count = this.count - 1;
      this.displayTick = this.finalResult[index].isSelected;
      this.selOption.label = this.count.toString() + " options Selected :" + this.selectedValuesLabels.toString();
      console.log('INDEX AT UNSELECTING TIME: ' + index);
      console.log('this.selectedValuesLabels AT DELETION TIME: ' + this.selectedValuesLabels);
      console.log('COUNT DELETED TIME: ' + this.count);
      console.log('DELETED ITEM : ' + x); 
    }

    //on click firing the custom event..
    const selectedEvent = new CustomEvent("select", {
      detail: this.selectedTickedOptions
    });
    this.dispatchEvent(selectedEvent);
  }
  alertplus() {
    console.log("PLUS clicked");
    const selectEvent = new CustomEvent("select", {
      detail: ""
    });
    this.dispatchEvent(selectEvent);
  }
  handleRemoveValue() {
    this.count = 0;
    this.selOption.label = "";
    this.selOption.value = "";
    this.showSelectedAccountIcon = false;
    this.recordSelected = true;
    this.searchIconName = "utility:search";
    this.style = "padding-left:-30px";
    this.options = "";

    for (let i = 0; i < this.selectedTickedOptions.length; i++) {
      if (this.selectedTickedOptions[i].isSelected === true) {
        this.selectedTickedOptions[i].isSelected = false;
      }
    }
  }
  showPopUp() {
    this.recordSelected = false;
  }
  datadikhau() {
    this.iconClass = "slds-hidden";
  }
}