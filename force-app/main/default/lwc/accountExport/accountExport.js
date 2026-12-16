import { LightningElement } from 'lwc';
import loadDataExcelUsingLwc from '@salesforce/apex/AccountListcontroller.loadDataExcelUsingLwc';

export default class AccountExport extends LightningElement {

    async handleExport() {
        try {
            const accounts = await loadDataExcelUsingLwc();

            // Build CSV/Excel content
            let csvContent = 'data:text/csv;charset=utf-8,';
            csvContent += 'Id,Name,Email,Phone\n'; // header row

            accounts.forEach(acc => {
                let row = `${acc.Id},${acc.Name},${acc.Email__c || ''},${acc.Phone || ''}`;
                csvContent += row + '\n';
            });

            // Create downloadable link
            const encodedUri = encodeURI(csvContent);
            const link = document.createElement('a');
            link.setAttribute('href', encodedUri);
            link.setAttribute('download', 'AccountsExport.csv');
            document.body.appendChild(link);
            link.click();
            document.body.removeChild(link);

        } catch (error) {
            console.error('Error exporting accounts: ', error);
        }
    }

}