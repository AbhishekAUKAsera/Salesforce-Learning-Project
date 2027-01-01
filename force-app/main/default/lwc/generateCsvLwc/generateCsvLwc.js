import { LightningElement, track, wire } from "lwc";
import fetchContact from "@salesforce/apex/ContactController.fetchContact";

// datatable columns
const cols = [
  { label: "Name", fieldName: "Name" },
  { label: "Email", fieldName: "Email" },
  { label: "Phone", fieldName: "Phone", type: "phone" },
  { label: "LeadSource", fieldName: "LeadSource" },
  { label: "Account Id", fieldName: "AccountId" }
];

export default class GenerateCsvLwc extends LightningElement {
  @track columns = cols;
  @track error;
  @track data;

  @wire(fetchContact, {})
  wireResult({ error, data }) {
    if (data) {
      this.data = data;
      console.log("this.data:::: " + JSON.stringify(this.data));
    } else if (error) {
      this.error = error;
      console.log(error);
    }
  }
 /*
 I read your `generateCsvLwc.js` and `generateCsvLwc.html`. Here is a complete, line-by-line explanation of the `downloadCSVFile()` method.

---

## Overall Agenda (What This Method Achieves)

The `downloadCSVFile()` method reads the contact records already loaded into the component (`this.data`), dynamically builds a comma-separated values (CSV) string in memory (headers + data rows), and triggers the browser to download it as a file named **`Contact Data.csv`**. It does **not** call Apex or make a server round-trip — everything happens client-side.

It is wired to the **Download CSV** button in your HTML (line 35 of `generateCsvLwc.html`), so it runs only when the user clicks that button.

---

## Line-by-Line Explanation

### Building the CSV content

| Line | Code | What it does | Why it's written / Agenda | What we achieve |
|------|------|--------------|---------------------------|-----------------|
| 30 | `let rowEnd = "\n";` | Declares a variable holding a newline character. | CSV files separate each row with a newline. | A reusable line-break token to append after the header and every data row. |
| 31 | `let csvString = "";` | Initializes an empty string. | We will accumulate the entire CSV (header + all rows) into one string before downloading. | A blank buffer that will hold the final CSV file content. |
| 33 | `let rowData = new Set();` | Creates a JavaScript `Set`. | A Set automatically stores only **unique** values. We collect every field name that appears across all records, so duplicate keys are removed automatically. | A collection of unique column names (keys) discovered from the data. |
| 36–44 | `this.data.forEach(function (record) { ... })` | Loops through every contact record returned by the wire adapter. | We don't want to hardcode columns; we want the CSV to include whatever fields exist in the records. | Scans all records and injects every field name (`Name`, `Email`, `Phone`, etc.) into the `rowData` Set. |
| 37 | `console.log("RECORD AT 37: ...")` | Debug log printing the full record JSON. | Temporary debugging to inspect what the wire returned. | Visibility into each record during development. |
| 38 | `console.log('Object.keys(record) ...')` | Debug log printing the array of keys for the current record. | Helps verify which fields exist on each record. | Debug visibility. |
| 39 | `Object.keys(record).forEach(function (key) { ... })` | Iterates the field names of the current record. | We need to extract every property name so it can become a CSV header. | Each field name is handed to the next line. |
| 40–42 | `console.log(...)` | More debug logs for the key and full record. | Debugging during development. | Debug visibility. |
| 43 | `rowData.add(key);` | Adds the field name to the Set. | Because it's a Set, adding the same key twice (e.g. `Name` appears on every contact) only stores it once. | `rowData` now contains all unique keys across all records (e.g. `Id`, `Name`, `Email`, `Phone`, ...). |
| 46 | `rowData = Array.from(rowData);` | Converts the Set back into a regular Array. | Sets don't have `.join()` or numeric indexing, which we need next. Arrays preserve insertion order, so column order stays consistent. | `rowData` is now an ordered array of unique field names, ready to be joined into a header row. |
| 49 | `csvString += rowData.join(",");` | Joins all keys with commas and appends to `csvString`. | The first row of any CSV is the header row (`Id,Name,Email,...`). | `csvString` now contains the header line. |
| 51 | `csvString += rowEnd;` | Appends a newline after the header. | Moves the "cursor" to the next row so data starts on line 2. | Header row is terminated; ready for data rows. |
| 55–77 | `for (let i = 0; i < this.data.length; i++) { ... }` | Main loop: iterates every contact record to build its CSV row. | We need one line per record in the output file. | Each record becomes one row in the CSV. |
| 56 | `let colValue = 0;` | Counter tracking which column we're on within the current row. | Used to decide whether to prefix a comma (no comma before the first value). | Tracks column position so commas are placed correctly. |
| 59–60 | `for (let key in rowData) { if (rowData.hasOwnProperty(key)) {` | Loops over indices of the `rowData` array and guards against inherited prototype properties. | `for...in` can pick up properties from `Array.prototype`; `hasOwnProperty` ensures we only process real array indices. | Safe iteration over only the actual column names. |
| 63 | `let rowKey = rowData[key];` | Gets the actual field name (e.g. `"Name"`) at this index. | We need the column name to look up the value in the current record. | `rowKey` holds the current column name. |
| 66–68 | `if (colValue > 0) { csvString += ","; }` | Adds a comma before every value except the first one in the row. | CSV format: values are comma-separated; no leading comma before the first field. | Proper comma separation between columns. |
| 70–71 | `let value = this.data[i][rowKey] === undefined ? "" : this.data[i][rowKey];` | Reads the field value from the current record; if it's `undefined`, substitutes an empty string. | Some records may be missing a field (e.g. no Phone). A blank cell is better than the literal word "undefined" in the CSV. | Safe value extraction with a blank fallback for missing data. |
| 72 | `csvString += '"' + value + '"';` | Wraps the value in double quotes and appends it. | Quoting protects values that contain commas, newlines, or special characters so they don't break CSV parsing. | Each cell is safely quoted. |
| 73 | `colValue++;` | Increments the column counter. | Prepares the comma logic for the next field in this row. | Counter moves to the next column. |
| 76 | `csvString += rowEnd;` | Appends a newline after finishing the current record's row. | Moves to the next line so the next contact starts on a new row. | One complete row is added to the CSV string. |

---

### Triggering the browser download

| Line | Code | What it does | Why it's written / Agenda | What we achieve |
|------|------|--------------|---------------------------|-----------------|
| 80 | `let downloadElement = document.createElement("a");` | Creates a hidden anchor (`<a>`) element in the DOM. | An anchor with a `download` attribute and a `click()` is the standard way to trigger a file download from JavaScript without a server. | A download trigger element. |
| 83–84 | `downloadElement.href = "data:text/csv;charset=utf-8," + encodeURI(csvString);` | Sets the anchor's `href` to a Data URI containing the CSV text. `encodeURI` encodes special characters. | The browser treats the Data URI as a file. `text/csv` tells the browser it's a CSV file; `charset=utf-8` ensures special characters render correctly. | The CSV content is packaged into a downloadable URL. |
| 85 | `downloadElement.target = "_self";` | Sets the target to the current window/tab. | Standard practice for download links. | Ensures the download happens in the current context. |
| 87 | `downloadElement.download = "Contact Data.csv";` | Suggests the filename for the downloaded file. | Tells the browser what to name the file instead of a generic name. | The user receives a file named **`Contact Data.csv`**. |
| 89 | `document.body.appendChild(downloadElement);` | Appends the anchor to the document body. | Required for **Firefox** (and older browsers) — the anchor must be attached to the DOM before `.click()` works. | Element is now part of the page (invisible to user). |
| 91 | `downloadElement.click();` | Programmatically clicks the anchor. | This triggers the browser's download mechanism. | The browser downloads `Contact Data.csv` with the generated content. |

---

## Example Output

If `this.data` contains:

```json
[
  { "Id": "003...", "Name": "John Doe", "Email": "john@example.com", "Phone": "1234567890" },
  { "Id": "003...", "Name": "Jane Smith", "Email": "jane@example.com" }
]
```

The generated CSV will look like:

```csv
Id,Name,Email,Phone
"003...","John Doe","john@example.com","1234567890"
"003...","Jane Smith","jane@example.com",""
```

Notice:
- Headers are discovered dynamically (note `Phone` is included even though Jane's record lacks it).
- Missing values become blank (`""`).
- All cells are double-quoted.

---

## Summary

| Goal | How the method does it |
|------|------------------------|
| Know which columns to include | Scans `Object.keys()` of every record and deduplicates via a `Set`. |
| Build a valid CSV | Joins keys with commas, quotes each value, substitutes `""` for `undefined`, ends each row with `\n`. |
| Make the browser download it | Creates an `<a>` with a `data:text/csv` Data URI, sets a filename, and calls `.click()`. |
| Avoid server calls | Everything is done client-side in the browser using data already wired from Apex. |

If you want, I can also suggest improvements (e.g., removing the noisy `console.log`s, handling values that contain double-quotes, or using `encodeURIComponent` instead of `encodeURI` for safer CSV encoding).
 */
  downloadCSVFile() {
    //CSV files separate each row with a newline.
    let rowEnd = "\n";
    //We will accumulate the entire CSV (header + all rows) into one string before downloading.
    let csvString = "";
    // A Set automatically stores only unique values. We collect every field name that appears across all records, so duplicate keys are removed automatically.
    //A collection of unique column names (keys) discovered from the data.
    let rowData = new Set();

    // We don't want to hardcode columns; we want the CSV to include whatever fields exist in the records.
    //Scans all records and injects every field name (Name, Email, Phone, etc.) into the rowData Set.
    this.data.forEach(function (record) {
      //RECORD AT 37: {"Id":"003dM00002a7XuLQAU","Name":"Aarav Sharma","Email":"abhishek.kasera7@well.com","AccountId":"001dM00004OwtaZQAR"}
      console.log("RECORD AT 37: " + JSON.stringify(record));
      //Object.keys(record) Id,Name,Email,AccountId - > Helps verify which fields exist on each record.
      console.log('Object.keys(record) ' + Object.keys(record));
      Object.keys(record).forEach(function (key) {
        console.log("keys: " + JSON.stringify(key));//AccountId //Id //Email //Name
        //record in object.keys: {"Id":"003dM00002a7XuLQAU","Name":"Aarav Sharma","Email":"abhishek.kasera7@well.com","AccountId":"001dM00004OwtaZQAR"}
        console.log("record in object.keys: " + JSON.stringify(record));
        //Because it's a Set, adding the same key twice (e.g. Name appears on every contact) only stores it once.
        //rowData now contains all unique keys across all records (e.g. Id, Name, Email, Phone, ...).
        rowData.add(key);
      });
    });
    // Array.from() method returns an Array object from any object with a length property or an iterable object.
    rowData = Array.from(rowData);
    console.log("ROWdata:  " + JSON.stringify(rowData)); //ROWdata:  ["Id","Name","Email","AccountId","Phone","LeadSource"]
    // splitting using ','
    csvString += rowData.join(","); 
    console.log("csvString with rowData.join(","):  " + JSON.stringify(csvString));//"Id,Name,Email,AccountId,Phone,LeadSource"
    //Appends a newline after the header.Moves the "cursor" to the next row so data starts on line 2.Header row is terminated; ready for data rows.
    csvString += rowEnd;
    console.log("csvString with rowEnd:  " + JSON.stringify(csvString)); //"Id,Name,Email,AccountId,Phone,LeadSource\n"

    // Main loop: iterates every contact record to build its CSV row.We need one line per record in the output file.Each record becomes one row in the CSV.
    for (let i = 0; i < this.data.length; i++) {
      //Tracks column position so commas are placed correctly.Used to decide whether to prefix a comma (no comma before the first value).Counter tracking which column we're on within the current row.
      let colValue = 0;

      // validating keys in data
      for (let key in rowData) {
        if (rowData.hasOwnProperty(key)) {
// Key value - Gets the actual field name (e.g. "Name") at this index.We need the column name to look up the value in the current record.rowKey holds the current column name
          // Ex: Id, Name
          let rowKey = rowData[key];
          console.log('rowKey ' + rowKey);
          // add , after every value except the first.
          if (colValue > 0) {
            csvString += ",";
          }
          // If the column is undefined, it as blank in the CSV file.
          let value =
            this.data[i][rowKey] === undefined ? "" : this.data[i][rowKey];
          csvString += '"' + value + '"';
          colValue++;
        }
      }
      csvString += rowEnd;
    }
    console.log('FINAL CSV STRING ' + csvString);
    // Creating anchor element to download
  //An anchor with a download attribute and a click() is the standard way to trigger a file download from JavaScript without a server.
    let downloadElement = document.createElement("a");

    // This  encodeURI encodes special characters, except: , / ? : @ & = + $ # (Use encodeURIComponent() to encode these characters).
    //Sets the anchor's href to a Data URI containing the CSV text. encodeURI encodes special characters.The browser treats the Data URI as a file. text/csv tells the browser it's a CSV file; charset=utf-8 ensures special characters render correctly.
    downloadElement.href =
      "data:text/csv;charset=utf-8," + encodeURI(csvString);
    downloadElement.target = "_self";//Sets the target to the current window/tab.
    // Suggests the filename for the downloaded file.
    downloadElement.download = "Contact Data.csv";
    // Appends the anchor to the document body.Required for Firefox (and older browsers) — the anchor must be attached to the DOM before .click() works.Element is now part of the page (invisible to user).
    document.body.appendChild(downloadElement);
    // The browser downloads Contact Data.csv with the generated content.
    downloadElement.click();
  }
}