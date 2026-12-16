public class UpdateAWSFinalizer implements Finalizer {
    
    Public void execute(FinalizerContext ctx){
        String reqId = ctx.getRequestId();
        String jobId = ctx.getAsyncApexJobId();
        
        if(ctx.getResult() == system.ParentJobResult.SUCCESS){
            System.debug('Parent Queueable (job Id: ' + jobId + '): completedSuccessfully!');
        }
        else{
            
        }
    }

}