/*public class QuerychunkingQueable implements Queueable {
  private Database.Cursor locator;
  private integer position;

  public QuerychunkingQueable() {
    locator = Database.getCursor(
      'SELECT Id FROM Contact WHERE LastActivityDate = LAST_N_DAYS:400'
    );
    position = 0;
  }

  public void execute(QueueableContext ctx) {
    Integer remaining = locator.getNumRecords() - position;
    if (remaining <= 0) {
        return;
    }
    Integer chunkSize = Math.min(200, remaining);
    List<Contact> scope = locator.fetch(position, chunkSize);
    position += scope.size();

    System.debug('Locator.getNumRecords ' + locator.getNumRecords());
    System.debug('Position ' + position);

    if (position < locator.getNumRecords()) {
        System.enqueueJob(this);
    }
  }
}*/
public with sharing class QueryChunkingQueueable implements Queueable {
    private Database.Cursor locator;
    private Integer position;
  
    public QueryChunkingQueueable() {
        locator = Database.getCursor(
            'SELECT Id FROM Contact WHERE LastActivityDate = LAST_N_DAYS:400',
            AccessLevel.USER_MODE);
            /*
            Runs query in User Mode. Meaning:Object permissions enforced,Field permissions enforced,Sharing rules enforced.Equivalent to respecting user security.
            */
            System.debug('THE VALUE OF LOCATOR IS ' + locator);
        position = 0;
    }
  
    public void execute(QueueableContext ctx) {
      //Gets the number of rows returned in an Apex cursor from a Cursor.fetch(position, count) operation.
      System.debug('locator.getNumRecords() ' + locator.getNumRecords());
        Integer remainingRows = locator.getNumRecords() - position;
        if (remainingRows == 0) {
            return; // Nothing to do
        }
  
        // Take the minimum of batch size and remaining rows to avoid over-fetching
        Integer fetchSize = Math.min(200, remainingRows);
  
        List<Contact> scope = locator.fetch(position, 200);
        position += scope.size();
        // do something, like archive or delete the scope list records
        if (position < locator.getNumRecords()) {
            // process the next chunk
            System.enqueueJob(this);
        }
    }
  }