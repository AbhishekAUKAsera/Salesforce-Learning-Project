public class QueueableProcessor implements Queueable {
	private String wrapperJson;
    
    public QueueableProcessor(String wrapperJson){
        this.wrapperJson = wrapperJson;
    }
    public void execute(QueueableContext Qc){
        AccountWrapperSalesforceDevBlogExample wrapper = (AccountWrapperSalesforceDevBlogExample)JSON.deserialize(
        wrapperJson, AccountWrapperSalesforceDevBlogExample.class);
        if(wrapper.isHighValue){
            wrapper.account.description = 'Prcessed via Queueable';
            update wrapper.account;
        }
    }
    public static void triggerQueueable(){
        Account acc = [SELECT Id, Name FROM Account Limit 1];
        AccountWrapperSalesforceDevBlogExample wrapper = new AccountWrapperSalesforceDevBlogExample(acc, true, 'Abhishek Kasera');
        String wrapperJSON = JSON.serialize(wrapper);
        System.enqueueJob(new QueueableProcessor(wrapperJson));
    }
}