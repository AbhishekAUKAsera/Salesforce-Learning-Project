Global class ContactBatchSchedular implements System.Schedulable 
{
    global void Execute(System.SchedulableContext sc)
    {
        ContactBatch batch = new ContactBatch();
        Final Integer Batch_size = 10;
        //Database.executeBatch(batch);
        Database.executeBatch(batch, Batch_size);
        
        /*CronTrigger ct = [Select Id, CronJobDetailId, NextFireTime, PReviousFireTime, state, startTime, endTime, cronExpression, TimezoneSidKey,
                         OwnerId, lastModifiedById, CreatedById, CreatedDate, Timestriggered from CronTrigger
                         where Id=: sc.getTriggerId()];
        system.debug('CronTrigger ' + ct); */
    }
    
}