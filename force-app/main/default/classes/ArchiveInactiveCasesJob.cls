public class ArchiveInactiveCasesJob implements Schedulable {
  public void execute(SchedulableContext sc) {
    // Fetch Cases that are closed for more than 90 days
    List<Case> casesToArchive = [
      SELECT Id, Status, ClosedDate
      FROM Case
      WHERE Status = 'Closed' AND ClosedDate < LAST_N_DAYS:90
    ];

    for (Case c : casesToArchive) {
      c.status = 'Archived';
    }
    if (!casesToArchive.isEmpty()) {
      update casesToArchive;
      System.debug(casesToArchive.size() + ' cases Archived.');
    } else {
      System.debug('No Cases to Archive.');
    }
  }
}