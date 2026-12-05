/**
 * Queueable that chunks Contact query results using a Database.Cursor.
 */
public with sharing class QueryChunkingQueuable implements Queueable {
    /**
     * Database cursor used to chunk query results.
     */
    private Database.Cursor locator;
    /**
     * Current fetch position within the cursor.
     */
    private Integer position;

    /**
     * Constructs a QueryChunkingQueuable that queries Contact records.
     */
    public QueryChunkingQueuable(){
        locator = Database.getCursor('SELECT Id FROM Contact');
        position = 0;
    }
    /**
     * Executes the queueable job, fetching a chunk of records and re-enqueueing
     * if more records remain.
     *
     * @param context the QueueableContext for the current job
     */
    public void execute(QueueableContext context) {
        
        // Stop if we have already processed all records
        if (position >= locator.getNumRecords()) {
            return;
        }

        Integer remaining = locator.getNumRecords() - position;
        Integer fetchSize = Math.min(200, remaining);

        List<Contact> scope = locator.fetch(position, fetchSize);
        System.debug('SCOPE ' + scope);
        System.debug('Locator.getNumRecords()  ' + locator.getNumRecords());

        position += scope.size();

        if (position < locator.getNumRecords()) {
            System.enqueueJob(this); 
        }
    }
}
