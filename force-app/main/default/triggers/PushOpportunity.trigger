trigger PushOpportunity on Opportunity (after Update) {
    for(Opportunity Opp : Trigger.New){
        if(opp.stageName != Trigger.oldMap.get(Opp.Id).StageName){
            Messaging.PushNotification msg = new Messaging.PushNotification();
            Map<String, Object> payload = Messaging.PushNotificationPayload.apple(
            opp.Name + ' is now ' + opp.stageName, '', null, null);
            msg.setPayload(payload);
            
            Set<String> users = new Set<String>();
            users.add(opp.ownerId);
            
            msg.send('Trailhead_Intro', users);
        }
    }

}