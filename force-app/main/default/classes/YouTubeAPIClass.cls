public class YouTubeAPIClass {
	public List<Items> items;
    
    public class Items{
        Public Snippet snippet;
        Public Statistics statistics;
    }
    public class Snippet{
        Public string Title;
        public String description;
        public String PublishedAt;
        public localized localized;
    }
    public class Statistics{
        public String viewCount;
        public String commentCount;
        public String subscriberCount;
        public Boolean hiddenSubscriberCount;
        public String VideoCount;
    }
    public class localized{
        public String title;	
        public String Description;
    }
    public static YouTubeAPIClass parse(String JSON){
        return (YouTubeAPIClass)System.JSON.deserialize(json, YouTubeAPIClass.class);
    }
}