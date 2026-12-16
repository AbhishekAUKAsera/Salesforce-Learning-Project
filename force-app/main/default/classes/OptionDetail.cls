//this is for return result or for the response..
public class OptionDetail{
    @AuraEnabled
    public String label{ get; set; }
    @AuraEnabled
    public String value{ get; set; }
    @AuraEnabled
    public Boolean isSelected{ get; set; }
    
    public OptionDetail(String label, String value, Boolean isSelected){
        this.label = label;
        this.value = value;
        this.isSelected = isSelected;
    }
}