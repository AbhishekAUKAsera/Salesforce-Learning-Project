public class ApprovalTutorial 
{
    Public void ApprovalTut()
    {
        List<Case> aicList = [select id from Case];
        Map<Id, Case> aic = new MAp<Id, case>(aicList);
        List<ProcessInstance> pilist = [Select id, TargetObjectId, status, completedDate, LastActorId, submittedById, createdDate, 
              (Select id, ProcessInstanceId, StepStatus, OriginalActorId, ActorId, createdDate, SystemModStamp from stepsandworkitems order by createddate ASC)
                  from ProcessInstance where TargetObjectID in : aic.keyset()];
        Map<Id, ProcessInstanceHistory> phMap = new Map<Id, ProcessInstanceHistory>();
        for(ProcessInstance pi : pilist)
        {
            
        }
    }

}