public with sharing class chatterpost {
    public String Body { get; set; }
    public String userId { get; set; }

    public PageReference postFeed() {
        if (String.isBlank(userId) || String.isBlank(Body)) {
            ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR, 'Please enter both User ID and post content.'));
            return null;
        }

        try {
            FeedItem post = new FeedItem();
            post.ParentId = userId;
            post.Body = Body;
            insert post;   // <-- this is what actually posts to Chatter

            ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM, 'Posted successfully!'));
            return null;   // stay on the same page
        }
        catch (Exception e) {
            ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR, 'Failed to post: ' + e.getMessage()));
            return null;
        }
    }
}