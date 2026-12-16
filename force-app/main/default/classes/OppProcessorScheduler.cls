public class OppProcessorScheduler implements Schedulable {

    public void Execute(schedulableContext sc){
        oppProcessor oppProcess = new OppProcessor();
        Database.executeBatch(oppProcess);
    }
}