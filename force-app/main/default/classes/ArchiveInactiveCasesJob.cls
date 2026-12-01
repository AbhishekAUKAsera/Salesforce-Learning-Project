/**
 * Schedulable job that archives inactive closed cases older than 90 days.
 */
 public with sharing class ArchiveInactiveCasesJob implements Schedulable{
   
    /**
     * Executes the scheduled job to archive inactive cases.
     * @param sc the SchedulableContext for the scheduled job
     */
    public void execute(SchedulableContext sc){
        // Validate read access on Case before SOQL
        if(!Schema.SObjectType.Case.isAccessible()) {
            return;
        }

        List<Case> casesToArchive = [SELECT Id, Status, ClosedDate FROM Case WHERE Status = 'Closed' AND ClosedDate < LAST_N_DAYS:90];

        for(Case c :casesToArchive){
            c.Status = 'Archived';
        }

        // Validate update access on Case before DML
        if(!Schema.SObjectType.Case.isUpdateable()) {
            return;
        }

        if(!casesToArchive.isEmpty()) {
            update casesToArchive;
            System.debug('Cases To archive Size () ' + casesToArchive.size());
        } else {
            System.debug('No cases to Archived ');
        }
    }
}