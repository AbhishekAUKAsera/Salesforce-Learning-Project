@isTest
public class SearchBoxParamsTest {
    public static testMethod void searchTest(){
        SearchBoxParams wrapper= new SearchBoxParams ();
        wrapper.objectName = 'Account';
        wrapper.searchField = 'Name';
        wrapper.optionField = 'Name';
        wrapper.searchChars = 3;
        wrapper.optionNumbers = 10;
        wrapper.searchText = 'a';
        
        SearchBoxParams wrappara= new SearchBoxParams ('Account', 'Name', 'Name', 3, 10, 'a');
        
        system.assertEquals('Account', wrapper.objectName);
        system.assertEquals('Name', wrapper.searchField);
        system.assertEquals('Name', wrapper.optionField);
        system.assertEquals(3, wrapper.searchChars);
        system.assertEquals(10, wrapper.optionNumbers);
        system.assertEquals('a', wrapper.searchText);
        
        searchRecordsController.fetchRecords(wrapper);
        
        SearchBoxParams wrapper2= new SearchBoxParams();
        wrapper2.objectName = '';
        wrapper2.searchField = '';
        wrapper2.optionField = '';
        wrapper2.searchChars = null;
        wrapper2.optionNumbers = null;
        wrapper2.searchText = '';
       // searchRecordsController.fetchRecords(wrapper2);
        
        SearchBoxParams wrapper3= new SearchBoxParams('', '', '', null, null, '');
       // searchRecordsController.fetchRecords(wrapper3);
    }

}