public class SampleAsyncJob implements Queueable {
    
    Public void execute(QueueableContext qc){
        UpdateAWSFinalizer f = new UpdateAWSFinalizer();
        System.attachFinalizer(f);
        
    }

}