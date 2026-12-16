import { LightningElement, track} from "lwc";

export default class ComboBoxExamples extends LightningElement {
  selectedValue = "";
  selectedCountry;
  @track cityOptions = [];
  fruitOptions = [
    { label: "Apple", value: "apple" },
    { label: "Orange", value: "orange" },
    { label: "Banana", value: "banana" }
  ];

  countryOptions = [
    { label: "USA", value: "usa" },
    { label: "Canada", value: "canada" }
  ];

  handleChange(event) {
    this.selectedValue = event.detail.value;
    window.alert("SELECTED " + this.selectedValue);
  }
  handleCountryChange(event) {
    this.selectedCountry = event.detail.value;
    window.alert("Selected Country " + this.selectedCountry);
    this.cityOptions = this.getCities(this.selectedCountry);
  }
  getCities(country) {
    const cities = {
      usa: [
        { label: "New York", value: "ny" },
        { label: "Los Angeles", value: "la" }
      ],
      canada: [
        { label: "Toronto", value: "to" },
        { label: "Vancouver", value: "vc" }
      ]
    };
    return cities[country] || [];
  }
}