public with sharing class SearchBoxParams {
    @AuraEnabled
    public String objectName{ get; set; }
    @AuraEnabled
    public String searchField{ get; set; }  //
    @AuraEnabled
    public String optionField{ get; set; }//
    @AuraEnabled
    public Integer searchChars{ get; set; } //
    @AuraEnabled
    public Integer optionNumbers{ get; set; } //
    @AuraEnabled
    public String searchText{ get; set; } 
    
    
    public SearchBoxParams(String objectName, String searchField, String optionField, integer searchChars, integer optionNumbers, String searchText){
        this.objectName = objectName;
        this.searchField = searchField;
        this.optionField = optionField;
        this.searchChars = searchChars;
        this.optionNumbers = optionNumbers;
        this.searchText = searchText;
    }
    public SearchBoxParams(){
        
    }
}