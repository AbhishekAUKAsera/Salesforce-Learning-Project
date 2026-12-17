import { LightningElement } from 'lwc';
import loadDataExcelUsingLwc from '@salesforce/apex/AccountListcontroller.loadDataExcelUsingLwc';

export default class AccountExport extends LightningElement {

    async handleExport() {
        try {
            const accounts = await loadDataExcelUsingLwc();

            // Build CSV/Excel content
            //Create CSV data URI prefix – starts a string that tells the browser “this is CSV data with UTF‑8 encoding”.
            let csvContent = 'data:text/csv;charset=utf-8,';
            //Add header row – adds the column names (Id, Name, Email, Phone) followed by a newline.
            csvContent += 'Id,Name,Email,Phone\n'; // header row

            //Loop through each account – iterates over the list of accounts returned from Apex.
            accounts.forEach(acc => {
                let row = `${acc.Id},${acc.Name},${acc.Email__c || ''},${acc.Phone || ''}`;
                csvContent += row + '\n';
            });

            // Create downloadable link
            //Encode the CSV string – converts special characters (commas, newlines, etc.) into a URI‑safe format.
            const encodedUri = encodeURI(csvContent);
            const link = document.createElement('a');
            //Set the link’s href to the encoded CSV – tells the browser “this link points to our CSV data”.
            link.setAttribute('href', encodedUri);
            //Set the file name – tells the browser to save the file as AccountsExport.csv instead of navigating to the URL.
            link.setAttribute('download', 'AccountsExport.csv');
            //Add the link to the page’s body – makes the <a> element part of the DOM (though it’s hidden).
            document.body.appendChild(link);
            //Programmatically click the link – triggers the browser’s download mechanism.  
            //Link ko programatically click kar rahe hain taake download shuru ho jaye.
            link.click();
            //Clean up – remove the temporary link – deletes the <a> element from the DOM after the download.
            //Temporary link ko hatake rahe hain page ko saaf rakhne ke liye.
            document.body.removeChild(link);

        } catch (error) {
            console.error('Error exporting accounts: ', error);
        }
    }

}