public with sharing class SearchRecordsController {
    
    @AuraEnabled
    public static List<OptionDetail> fetchRecords(SearchBoxParams wrapper){ 
        List<OptionDetail> lstDetail = new List<OptionDetail>();
        List < sObject > returnList = new List < sObject > ();
        //Try{
            System.debug('wrapper' + wrapper);
            
            if(wrapper != null){
                String searchText = '%' +  wrapper.searchText  + '%';
                String sQuery =  'SELECT '+ wrapper.optionField + ' FROM ' + wrapper.objectName + ' ' + ' WHERE ' + ' ' + wrapper.searchField + ' LIKE :searchText'  + ' Limit '+ String.valueOf(wrapper.optionNumbers);
                System.debug('sOQL ' + sQuery);
                List <sObject> lstOfRecords = Database.query(sQuery); 
                System.debug('LIST OF RECORDS FETCHED ' + lstOfRecords);
                for(integer i = 0; i < lstOfRecords.size(); i++ ){
                    system.debug('lstOfRecords[i] ' + lstOfRecords[i]);
                    OptionDetail od = new OptionDetail(String.valueOf(lstOfRecords[i].get(wrapper.optionField)), String.valueOf(lstOfRecords[i].Id), false);
                    lstDetail.add(od);
                    System.debug('LSTDETAIL.....: ' + lstDetail);
                    // System.debug('LSTDETAIL.label.....: ' + od.label);
                }
            }   
       // }
       /* catch(QueryException ex){
            System.debug('Catch Block: ' + ex.getMessage() +' ' +  ex.getLineNumber() + ' '+ ex.getCause());
        }*/
        return lstDetail;
    }
    
    //this is for return result or for the response..
    /*
    public class OptionDetail{
        @AuraEnabled
        public String label{get;set;}
        @AuraEnabled
        public String value{get;set;}
        
        public OptionDetail(String label, String value){
            this.label = label;
            this.value = value;
        }
    }*/
    //this wrapper is for parameter purpose i.e all @api
    /*
    public class SearchBoxParams{
        @AuraEnabled
        public String objectName{get; set;}
        @AuraEnabled
        public String searchField{get; set;}  //
        @AuraEnabled
        public String optionField{get; set;}//
        @AuraEnabled
        public Integer searchChars{get; set;} //
        @AuraEnabled
        public Integer optionNumbers{get; set;} //
        @AuraEnabled
        public String searchText{get; set;} 
        
        public SearchBoxParams(String objectName, String searchField, String optionField, integer searchchars, integer optionNumbers, String searchText){
            this.objectName = objectName;
            this.searchField = searchField;
            this.optionField = optionField;
            this.searchChars = searchchars;
            this.optionNumbers = optionNumbers;
            this.searchText = searchText;
        }
        public SearchBoxParams(){
            
        }
    }*/
    
}