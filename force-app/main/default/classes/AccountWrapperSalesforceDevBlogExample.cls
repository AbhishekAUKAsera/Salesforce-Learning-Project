//Efficiently Passing Wrapper Classes to Future and Queueable Methods in Salesforce
//https://thesalesforcedev.in/2025/06/22/efficiently-passing-wrapper-classes-to-future-and-queueable-methods-in-salesforce/
public class AccountWrapperSalesforceDevBlogExample {
    public Account account {get; set;}
    public Boolean isHighValue {get; set;}
    public String ownerName {get;set;}
    
    public AccountWrapperSalesforceDevBlogExample(Account account, Boolean isHighValue, String ownerName){
        this.account = account;
        this.isHighValue = isHighValue;
        this.ownerName = ownerName;
    }
}