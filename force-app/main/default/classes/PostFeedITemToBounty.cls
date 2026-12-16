public class PostFeedITemToBounty 
{
    @AuraEnabled()
    Public static List<FeedItem> FetchFeedITem()
    {
        try 
        {
            List<FeedItem> feedItemList = [select Id, Body, BestCommentId,  CreatedDate, LikeCount, LinkUrl, ParentId, RelatedRecordId, Title, Type from FeedItem 
                         where Type='QuestionPost'];
            return feedItemList;
        }
        catch (Exception e) 
        {
            System.debug('Exception: '+e.getMessage());
            return null;
        }
    }

    @AuraEnabled()
    Public static String saveFeedItem(String Name, Decimal Points, String QuestionId)
    {
        try
        {
            Bounty__c bt = new bounty__c();
            bt.Name = Name;
            bt.points__c = Points;
            bt.QuestionId__c = QuestionId;
            insert bt;

            String BountyID = bt.id;
            return BountyID;
        }
        catch(Exception ex)
        {
            return ex.getMessage();
        }
        
    }
    
}