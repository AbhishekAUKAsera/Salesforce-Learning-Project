public with sharing class flowController {
  @AuraEnabled
  public static outputWrapper getFlowInputs() {
    outputWrapper wrapper = new OutputWrapper();
    wrapper.record = [SELECT Id, Name FROM Account LIMIT 1];
    wrapper.recordList = [SELECT Id, Name FROM Account LIMIT 10];
    apexInput inputvariable = new ApexInput();
    inputvariable.stringvalue = 'test';
    wrapper.WrapperInput = inputvariable;
    wrapper.wrapperInputList = new apexInputList();
    wrapper.wrapperInputList.wrapperList = new List<apexInput>{ inputVariable };
    return wrapper;
  }
  public class outputWrapper {
    @AuraEnabled
    public account record { get; set; }
    @AuraEnabled
    public List<Account> recordList { get; set; }
    @auraEnabled
    public apexInput WrapperInput { get; set; }
    @AuraEnabled
    public apexInputList WrapperInputList { get; set; }
  }
}