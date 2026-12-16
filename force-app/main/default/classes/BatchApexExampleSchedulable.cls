global class BatchApexExampleSchedulable implements Schedulable
{
    global void execute(SchedulableContext sc) 
    {
        BatchApexExample b = new BatchApexExample(); 
        database.executebatch(b);
    }
}

/*
 BatchApexExampleSchedulable batch = new BatchApexExampleSchedulable();
String sch = '0 0 8 * * ? 2022';
String jobIDNew = system.schedule('Batch Scheduled', sch, batch);
*/