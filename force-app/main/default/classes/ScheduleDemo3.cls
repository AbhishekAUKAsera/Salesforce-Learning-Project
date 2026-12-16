Global class ScheduleDemo3 implements schedulable {
    
    global void execute(schedulableContext sc){
        System.debug('In the Execute method of Schedule Job');
        
        StatefulDemo sd = new StatefulDemo();
        Database.executeBatch(sd);
        
    }

}