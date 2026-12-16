@RestResource(urlMapping = '/FeedbackServices/*')
global class TestFeedbackController {
    /*
		{
			"customerName" : "pankaj",
			"rating" : 4,
            "message" : "The service was great",
			"comments" : {
					"response_time" : "Very fast",
                    "friendliness" : "friendly staff",
                    "quality" : "High quality service"
			}
		}
     */
    @HttpPost
    global static void submitFeedback(){
        Map<String, Object> requestData = (Map<String, Object>) JSON.deserializeUntyped(RestContext.request.requestbody.toString());
        system.debug('REquest data ' + requestData);
        Feedback__c feedbackobj = new Feedback__c();
        feedbackobj.Rating__c = (Integer) requestData.get('rating');
        feedbackobj.Message__c = (String) requestData.get('message');
        feedbackobj.Name = (String) requestData.get('CustomerName');

        insert feedbackobj;

        List<Comment__c> commentobjList = new List<Comment__c>();
        Map<String, Object> comments = (Map<String, Object>)requestData.get('comments');
		system.debug('comments ' + comments);
        for(string comment : comments.keySet()){
            Comment__c commentobj = new Comment__c();
            commentobj.Feedback__c = feedbackobj.id;
            commentobj.Name = comment;
            commentobj.Comment_Description__c = (String)comments.get(comment);
            
            commentobjList.add(commentobj);
        }
        if(commentobjList.size()>0){
            insert commentobjList;
        }
        Restresponse res = RestContext.response;
        System.debug('RESPONSE ' + res);
        res.statuscode = 200;
        String returnstring = JSON.serialize(feedbackobj);
        res.responsebody = blob.valueOf(returnstring);
    }
}