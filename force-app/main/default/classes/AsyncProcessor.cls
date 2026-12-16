//https://thesalesforcedev.in/2025/06/22/efficiently-passing-wrapper-classes-to-future-and-queueable-methods-in-salesforce/
public class AsyncProcessor {
    @future
    public static void processWrapper(String wrapperJson){
        AccountWrapperSalesforceDevBlogExample wrapper = (AccountWrapperSalesforceDevBlogExample)JSON.deserialize(wrapperJson, AccountWrapperSalesforceDevBlogExample.class);
        System.debug('Deserialized Wrapper ' + wrapper);
        if(wrapper.isHighValue){
            wrapper.account.description = 'High-value Customer';
            update wrapper.account;
        }
    }
    public static void triggerfuture(){
        Account acc = [SELECT Id, Name FROM Account LIMIT 1];
        AccountWrapperSalesforceDevBlogExample wrapper = new AccountWrapperSalesforceDevBlogExample(acc, true, 'John Dow');
        // Serialize the wrapper object to JSON
        String wrapperJson = JSON.serialize(wrapper);
        System.debug('Serialized Wrapper ' + wrapperJson);
        
        // Call the future method
        AsyncProcessor.processWrapper(wrapperJson);
    }
}