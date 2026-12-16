@RestResource(urlMapping='/v1/BookManagement/')
global class bookManager {
    
    @HttpGet
    global static Book__c doGetBook()
    {
        Book__c book = new Book__c();
        Map<String, String> ParamsMap = RestContext.request.params;
        String bookId = ParamsMap.get('Id');
        book = [Select Id, Name, Price__c from Book__c where Id =: bookId];
        return book;
    }
    
    @HttpDelete
    global static String doDeleteBook()
    {
        Book__c book = new Book__c();
        Map<String, String> ParamsMap = RestContext.request.params;
        String bookId = ParamsMap.get('Id');
        book = [Select id, Name, Price__c from Book__c where id =: bookId];
        Delete book;
        Return 'RECORD DELETED SUCCESSFULLY';
    }
   /*  
     @HttpPost
    global static Book__c doCreateBook(String name, Decimal Price) //Sending or passing the Wrapper class type variable.
    {
        Book__c book = new Book__c(Name=name, Price__c=Price);
        insert book;
        return book;
    }
   */
    @HttpPost
    global static Book__c doCreateBook(BooksInfo bookInfo) //Sending or passing the Wrapper class type variable.
    {
        Book__c book = bookInfo.book;
        insert book;
        return book;
    }
    
     @HttpPut
    global static Book__c doUpdateBook(String name, Integer Amount)
    {
        Map<String, String> ParamsMap = RestContext.request.params;
        String bookId = ParamsMap.get('Id');
        Book__c book = new Book__c(Name = name, Id=bookId, Price__c = Amount);
        update book;
        return book;
    }
   //Preparing the Wrapper class.. 
    global class BooksInfo{
        Public Book__c book{get;set;}
    }

}