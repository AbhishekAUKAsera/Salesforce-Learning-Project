@isTest
private class searchRecordsControllerTest {
    static testMethod void testName(){
        SearchBoxParams wrapper= new SearchBoxParams ();
        wrapper.objectName = 'Account';
        wrapper.searchField = 'Name';
        wrapper.optionField = 'Name';
        wrapper.searchChars = 3;
        wrapper.optionNumbers = 10;
        wrapper.searchText = 'a';
        
        SearchBoxParams wrappara= new SearchBoxParams ('Account', 'Name', 'Name', 3, 10, 'a');
        
        OptionDetail opddetail = new OptionDetail('name', 'abhi');
        
        system.assertEquals('Account', wrapper.objectName);
        system.assertEquals('Name', wrapper.searchField);
        system.assertEquals('Name', wrapper.optionField);
        system.assertEquals(3, wrapper.searchChars);
        system.assertEquals(10, wrapper.optionNumbers);
        system.assertEquals('a', wrapper.searchText);
        
        system.assertEquals('name', opddetail.label);
        system.assertEquals('abhi', opddetail.value);
        
        
        searchRecordsController.fetchRecords(wrapper);
        OptionDetail opddetail1 = new OptionDetail('Name', '0015g00000xX5tpAAC');
        
        // SearchBoxParamsTest.searchTest();
        // OptionDetailTest.optionTest();
       
        SearchBoxParams wrapperAgain= new SearchBoxParams ();
        wrapperAgain.objectName = 'Account';
        wrapperAgain.searchField = 'Name';
        wrapperAgain.optionField = 'Name';
        wrapperAgain.searchChars = 3;
        wrapperAgain.optionNumbers = 10;
        wrapperAgain.searchText = 'a';
        
         OptionDetail opddetail2 = new OptionDetail(wrapperAgain.optionField, '0015g00000xX5tpAAC');
        searchRecordsController.fetchRecords(wrapperAgain);
      /*  
        if(wrapperAgain != null){
            String searchText = '%' +  wrapperAgain.searchText  + '%';
            String sQuery =  'SELECT '+ wrapperAgain.optionField + ' FROM ' + wrapperAgain.objectName + ' ' + ' WHERE ' + ' ' +wrapperAgain.searchField + ' LIKE :searchText'  + ' Limit '+ String.valueOf(wrapperAgain.optionNumbers);
            System.debug('sOQL ' + sQuery);
            List <sObject> lstOfRecords = Database.query(sQuery); 
            System.debug('LIST OF RECORDS FETCHED ' + lstOfRecords);
            for(integer i = 0; i < lstOfRecords.size(); i++ ){
                system.debug('lstOfRecords[i] ' + lstOfRecords[i]);
                OptionDetail od = new OptionDetail(String.valueOf(lstOfRecords[i].get(wrapperAgain.optionField)), String.valueOf(lstOfRecords[i].Id));
                // lstDetail.add(od);
                //System.debug('LSTDETAIL.....: ' + lstDetail);
                // System.debug('LSTDETAIL.label.....: ' + od.label);
            }
        }   */ 
    }
}