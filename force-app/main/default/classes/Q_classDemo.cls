public class Q_classDemo implements System.Queueable{
    Public Account acc;
    Public Q_classDemo(Account acc){
        this.acc = acc;
    }
    
    Public void Execute(QueueableContext context){
        //First Way
      /*  Account acc = new Account(Name='Queueable Apex Account');
        insert acc;*/
        
        //Second Way
        this.acc.Name = 'Lets testr it raveena';
        this.acc.Industry = 'Agriculture';
        update this.acc;
        
        //Chaining of jobs..
        Q_classDemo_1 job1 = new Q_classDemo_1(this.acc.Id);
        
        if(!Test.isRunningTest()){
            Id QueuejobbatchId1 = System.enqueueJob(job1);
        }
        /*
        AsyncApexJob queuekijobInfo = [SELECT Id, JobType, Status, JobItemsProcessed, TotalJobItems, NumberOfErrors, ApexClassId, MethodName FROM AsyncApexJob
                   where id =: QueuejobbatchId];
		System.debug('SECONDJOBINFO ' + queuekijobInfo);*/
    }
}