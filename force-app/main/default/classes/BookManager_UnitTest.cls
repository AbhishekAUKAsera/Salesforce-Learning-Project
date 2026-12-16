@isTest
public class BookManager_UnitTest {
    Public static TestMethod void unitTest_GetMethod(){
        Id bookId = createBookRecord();
        RestRequest request = new RestRequest();
        request.requestURI = '/services/apexrest/v1/BookManagement/';
        request.httpMethod = 'GET';
        
        request.addHeader('Content-Type', 'application/json');
        request.addHeader('Accept', 'application/json');
      
        request.addParameter('Id', bookId); //Since we are using 'Id' field in Map<String, String> ParamsMap = RestContext.request.params; // String bookId = ParamsMap.get('Id');
        
        RestContext.request = request; //if we don't assign this we will get attempt to dereference null error..
        
        Test.startTest();
        Book__c book = BookManager.doGetBook();
        System.assertEquals('Another Book', book.name);
        System.assertNotEquals(Null, Book.Id);
        Test.stopTest();
    }
    
    Public static TestMethod void unitTest_DeleteMethod(){
        Id bookId = createBookRecord();
        RestRequest request = new RestRequest();
        request.requestURI = '/services/apexrest/v1/BookManagement/';
        request.httpMethod = 'DELETE';
        
        request.addHeader('Content-Type', 'application/json');
        request.addHeader('Accept', 'application/json');
  
        request.addParameter('Id', bookId); //Since we are using 'Id' field in Map<String, String> ParamsMap = RestContext.request.params; // String bookId = ParamsMap.get('Id');
        
        RestContext.request = request; //if we don't assign this we will get attempt to dereference null error..
        
        Test.startTest();
        String DeletedMessage = BookManager.doDeleteBook();
        System.assertEquals('RECORD DELETED SUCCESSFULLY', DeletedMessage);
        Test.stopTest();
    }
    
    Public static TestMethod void unitTest_PostMethod(){
        RestRequest request = new RestRequest();
        request.requestURI = '/services/apexrest/v1/BookManagement/';
        request.httpMethod = 'POST';
        
        request.addHeader('Content-Type', 'application/json');
        request.addHeader('Accept', 'application/json');
        
        //Whenever we send the request to salesforce it will always accept blob..
        //Since we are passing the data through Wrapper class so we are creating the object of Wrapper class..
        BookManager.BooksInfo binfo = new BookManager.BooksInfo();
        binfo.book = new Book__c(Name = 'Test Book', Price__c = 123.98);
        String RequestBody = JSON.serialize(binfo);
        
        request.requestBody = Blob.valueOf(RequestBody);
        
        Test.startTest();
        Book__c book = BookManager.doCreateBook(binfo);
        System.assertEquals('Test Book', book.name); //as above we are passing name as 'Test Book' so we use assert here.
        System.assertNotEquals(Null, Book.Id);
        Test.stopTest();
    }
    Public static TestMethod void unitTest_UpdateMethod(){
        Id bookId = createBookRecord();
        RestRequest request = new RestRequest();
        request.requestURI = '/services/apexrest/v1/BookManagement/';
        request.httpMethod = 'POST';
        
        request.addHeader('Content-Type', 'application/json');
        request.addHeader('Accept', 'application/json');
      //request.addHeader('Authorization', 'Bearer ' +UserInfo.getSessionId());
      //in order to pass multiple Parameters in line 74 use Id=&Name=
        request.requestBody = Blob.valueOf('Updated book Name');
        request.addParameter('Id', bookId); //Since we are using 'Id' field in Map<String, String> ParamsMap = RestContext.request.params; // String bookId = ParamsMap.get('Id');
        
        //because of this line in main class ==> Map<String, String> ParamsMap = RestContext.request.params we use below line.
        RestContext.request = request; //if we don't assign this we will get attempt to dereference null error..
        
        Test.startTest();
        Book__c book = BookManager.doUpdateBook('Updated Book Name', 6789);
        System.assertEquals('Updated Book Name', book.name);
        System.assertNotEquals(Null, Book.Id);
        Test.stopTest();
    }
    
    Public static Id createBookRecord()
    {
        Book__c book = new Book__c(Name='Another Book');
        insert book;
        return book.Id;
    }
}