global class skillsBasedRouting 
{
    //All objects that we are using below will be available when we enable skills basedrouting and when we enable omni channel..
    @InvocableMethod
    Public static void routeUsingSkills(List<String> cases) //we will send the caseId to this method from Process Builder..
    {
        List<Case> caseObjects = [Select Id, Description, Language__c from Case where Id in : cases];
        for(Case caseobj : caseObjects)
        {
            //PendingServiceRouting route us to the best suitable agent.
            //RoutingModel = 'MostAvailable' , 'LeastAvailable'.
            //WorkItemId is the Id of the record that we are going to route to our agent..
            PendingServiceRouting psrobj = new PendingServiceRouting(CapacityWeight = 1, isReadyForRouting=False, RoutingModel='MostAvailable',
            RoutingPriority=1, RoutingType='SkillsBased', ServiceChannelId=getChannelId('Omni_Setup_Flow_Cases'), WorkItemId=caseobj.id);
            
            insert psrobj;
            
            psrobj = [Select id, IsReadyForRouting from PendingServiceRouting where id=: psrobj.id];
            System.debug('\n **** psrObj **** \n' + psrobj);
            //Now add Skill Requirements
            SkillRequirement srobj = new SkillRequirement(RelatedRecordId =psrobj.Id, skillId = getSkillId(caseobj.Language__c) /*skilllevel = 10 */);
            insert srobj;
            
            //Update Pending Service Routing is Readyfor Routing once the Skill is Assigned above..
            psrobj.IsReadyForRouting = True;
            System.debug('\n **** psrObj **** \n' + psrobj);
            update psrobj;
        }
        return;
    }
    Public static String getChannelId(String ChannelName)
    {
        ServiceChannel channel = [Select id from ServiceChannel where DeveloperName =: ChannelName];
        return channel.id;
    }
    Public static String getSkillId(String CaseLanguage)
    {
        string skillName = 'English';
        if(CaseLanguage != null)
        {
            skillName = CaseLanguage;           
        }
        Skill skill = [select id from skill where DeveloperName=: skillName];
        return skill.id;
    }

}