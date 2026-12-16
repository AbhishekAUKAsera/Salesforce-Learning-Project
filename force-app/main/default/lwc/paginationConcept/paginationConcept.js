import { LightningElement, track } from "lwc";
import getAccounts from "@salesforce/apex/AccountDataController.getAccounts";

export default class PaginationConcept extends LightningElement {
  @track pageNumber;
  @track keyword;
  @track data;
  @track sortedField;
  @track sortDirection;
  @track sortType;
  @track recordsPerPage = 10;
  @track isFirstPage = true;
  @track totalRecordsCount;
  @track totalPageCount;

  @track columns = [
    {
      label: "Account Name",
      fieldName: "Name",
      type: "text",
      initialWidth: 130,
      sortable: true,
      typeAttributes: {
        label: { fieldName: "Name" },
        target: "self",
        tooltip: "Click to View Account Details"
      },
      cellAttributes: {
        alignment: "left"
      }
    },
    {
      label: "SLA Expiration Date",
      fieldName: "SLAExpirationDate__c",
      type: "date-local",
      initialWidth: 130,
      sortable: true,
      cellAttributes: { alignment: "left" },
      typeAttributes: { year: "numeric", month: "numeric", day: "numeric" }
    },
    {
      label: "Annual Revenue",
      fieldName: "AnnualRevenue",
      type: "currency",
      initialWidth: 130,
      sortable: true,
      cellAttributes: { alignment: "left" }
    },
    {
      label: "Type",
      fieldName: "Type",
      type: "text",
      initialWidth: 130,
      sortable: true,
      cellAttributes: { alignment: "left" }
    }
  ];

  handleKeyWordChange(event) {
    this.pageNumber = 1;
    this.keyword = event.target.value;
    console.log("Search Keyword: " + JSON.stringify(this.keyword));

    this.handlePageChange();
  }
  handlePageChange() {
    getAccounts().then((result) => {
      this.data = result;
      if (result) {
        this.totalRecordsCount = result.length;
        console.log("TOTAL RECORDS " + this.totalRecordsCount);
        this.totalPageCount = this.totalRecordsCount / this.recordsPerPage;
        console.log("TOTAL PAGES " + this.totalPageCount);
      }
    });
  }
  handleSort(event) {
    this.pageNumber = 1;
    this.sortedField = event.detail.fieldName;
    console.log("this.sortedField " + JSON.stringify(this.sortedField));
    this.sortDirection = event.detail.sortDirection;
    console.log("this.sortDirection " + JSON.stringify(this.sortDirection));
    this.sortType = this.columns.find(
      (column) => this.sortedField === column.fieldName
    ).type;
    console.log("this.sortType " + JSON.stringify(this.sortType));
    this.handlePageChange();
  }
  get comboBoxOptions() {
    return [
      { label: "10", value: "10" },
      { label: "20", value: "20" },
      { label: "25", value: "25" },
      { label: "50", value: "50" },
      { label: "75", value: "75" },
      { label: "100", value: "100" }
    ];
  }
  handleComboboxChange(event) {
    this.pageNumber = 1;
    this.recordsPerPage = event.target.value;
    console.log("Number of REcords To display " + this.recordsPerPage);
    this.handlePageChange();
  }
  handlePreviousPage(event) {
    if(this.pageNumber > 1){
        this.pageNumber = this.pageNumber - 1;  
    }
    this.handlePageChange();
  }
  handleNextPage(event) {
    if(this.pageNumber < this.totalPageCount){
        this.pageNumber = this.pageNumber + 1;
    }
    this.handlePageChange();
  }
}