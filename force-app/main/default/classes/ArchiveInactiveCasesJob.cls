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
/*
You can run this class two ways: once on demand from Execute Anonymous, or on a recurring schedule from Setup.

## Part 1: Run once from Execute Anonymous

1. Deploy the class. Save `ArchiveInactiveCasesJob` in the Developer Console or Setup, and confirm it compiles.
2. Open the Developer Console. Click your name (top right) > **Developer Console**, or press the gear icon and choose it.
3. Open the window. In the Developer Console, go to **Debug > Open Execute Anonymous Window**, or press **Ctrl+E** (Cmd+E on Mac).
4. Enter this code:
   ```apex
   ArchiveInactiveCasesJob job = new ArchiveInactiveCasesJob();
   job.execute(null);
   ```
   The `execute` method doesn't use the `SchedulableContext` parameter, so passing `null` works.
5. Check **Open Log** (the box at the bottom of the window).
6. Click **Execute**.
7. Review the log. Look for the `System.debug` line: either "N cases Archived." or "No Cases to Archive."

## Part 2: Schedule it from Setup

**Option A: Setup UI (Schedule Apex)**

1. Click the gear icon > **Setup**.
2. In Quick Find, type **Apex Classes** and open it.
3. Click **Schedule Apex**.
4. Fill in the form:
   - **Job Name**, for example `Archive Inactive Cases`
   - **Apex Class**: `ArchiveInactiveCasesJob`
   - **Frequency**: Weekly or Monthly (the UI usually doesn't offer daily)
   - **Start** and **End** dates
   - **Preferred Start Time**
5. Click **Save**.

**Option B: Daily schedule through Execute Anonymous**

If you want the job to run every day, schedule it in code instead. Run this in Execute Anonymous:

```apex
System.schedule('Archive Inactive Cases Daily', '0 0 2 * * ?', new ArchiveInactiveCasesJob());
```

The cron expression `0 0 2 * * ?` means every day at 2:00 AM in the user's time zone. Other examples:
- Every Sunday at midnight: `0 0 0 ? * SUN`
- First day of each month at 1:00 AM: `0 0 1 1 * ?`

## Checking and stopping the job

- **Check:** Setup > **Scheduled Jobs** lists the job and its next run time.
- **Stop:** Click **Del** next to the job in Scheduled Jobs, or run `System.abortJob('<JobId>');` with the ID from that page.

## Things to check before you rely on this

- **Valid status value:** The class sets `Status = 'Archived'`. If `Archived` isn't an active value in the Case Status picklist, the `update` fails. Add the value in Setup > Object Manager > Case > Fields & Relationships > Status first.
- **Closed Case status:** The query uses `Status = 'Closed'`, so confirm that matches your picklist value exactly.
- **Large volumes:** A plain `SELECT` with `update` is limited to 50,000 query rows and 10,000 DML rows per transaction. If many Cases qualify, convert the class to a `Database.Batchable` job so it processes them in chunks.
- **Test first:** Run the Execute Anonymous step in a sandbox before scheduling it in production.
*/