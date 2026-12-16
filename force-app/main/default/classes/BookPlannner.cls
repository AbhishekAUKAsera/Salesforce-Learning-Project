global class BookPlannner {
   /*  
     webservice static Book__c CreateBook(String Name)
    {
        Book__c book = new Book__c();
        book.name = Name;
        insert book;
        return book;
    }
   */
    global class BookPlan{
        webservice String BookName;
        webservice Decimal Price;
        webservice String Author;
        webservice String bookId;
    }
    webservice static BookPlan CreateBook(BookPlan plan)
    {
        Book__c book = new Book__c();
        book.name = plan.BookName;
        book.Price__c = plan.Price;
        book.Author__c = plan.Author;
        insert book;
        plan.bookId = book.id;
        return plan;
    }
}