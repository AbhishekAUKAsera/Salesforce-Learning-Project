//This Apex class is designed to fetch Account records from your Salesforce database specifically so they can be exported and downloaded as an Excel file.
public with sharing class AccountListcontroller {
  public string xmlheader { get; set; }
  public string endfile { get; set; }
  public list<account> dataList { get; set; }

  public void loadDataExcel() {
    xmlheader = '<?xml version="1.0"?><?mso-application progid="Excel.Sheet"?>';
    endfile = '</Workbook>';
    list<Account> lstAccount = new List<Account>();
    lstAccount = [
      SELECT Id, Name, Email__c, Phone
      FROM Account
      ORDER BY Name ASC
    ];
    datalist = lstAccount;
  }
  //- Removed xmlheader and endfile properties because in LWC we’ll handle file generation on the client side (JavaScript).
  @AuraEnabled(cacheable=true)
  public static List<Account> loadDataExcelUsingLwc() {
    return [SELECT Id, Name, Email__c, Phone FROM Account ORDER BY Name ASC];
  }
}