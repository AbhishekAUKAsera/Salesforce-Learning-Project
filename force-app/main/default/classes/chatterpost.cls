public with sharing class chatterpost {
  public String Body { get; set; }
  public string userId { get; set; }

  public void postFeed() {
    FeedItem post = new FeedItem();
    post.parentId = userId;
    post.Body = body;
  }
}