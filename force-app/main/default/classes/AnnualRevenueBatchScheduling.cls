global class AnnualRevenueBatchScheduling implements System.schedulable {
    global void Execute(System.SchedulableContext sContext){
        CalculateTotalRevenueBatch accBatch = new CalculateTotalRevenueBatch();
        Database.executeBatch(accBatch, 20);
    }

}