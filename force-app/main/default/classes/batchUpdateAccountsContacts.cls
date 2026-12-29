/**
 * BatchUpdateAccountsContacts
 * ---------------------------
 * Mass-updates every Account and its child Contacts:
 *   - Account.Description        = 'Test'
 *   - Account.NumberOfEmployees  = 70
 *   - Contact.LastName           = 'test+a'
 *
 * Features:
 *   - Database.Stateful  : success/failure tracking survives across all chunks
 *   - Partial DML        : one bad record does not roll back the whole chunk
 *   - Schedulable        : can be scheduled, e.g.
 *         System.schedule('Nightly Account/Contact Update',
 *                         '0 0 0 * * ?', new batchUpdateAccountsContacts());
 *   - Emails a summary to the job submitter in finish()
 *
 * WARNING: This processes ALL Accounts/Contacts (same as the original).
 *          Run only in Sandbox/Dev orgs unless that is truly intended.
 */
global without sharing class batchUpdateAccountsContacts
    implements Database.Batchable<sObject>, Database.Stateful, Schedulable {

    // ----- Configurable values (no more magic strings/numbers buried in code) -----
    private static final String ACCOUNT_DESCRIPTION       = 'Test';
    private static final Integer ACCOUNT_EMPLOYEE_COUNT   = 70;
    private static final String CONTACT_LAST_NAME         = 'test+a';
    private static final Integer BATCH_SCOPE_SIZE         = 100;
    private static final Integer MAX_ERRORS_IN_EMAIL      = 100; // cap email size / heap

    // ----- Stateful tracking (separated per object, unlike the original) -----
    private Set<Id> successfulAccountIds = new Set<Id>();
    private Set<Id> failedAccountIds     = new Set<Id>();
    private Set<Id> successfulContactIds = new Set<Id>();
    private Set<Id> failedContactIds     = new Set<Id>();
    private List<String> errorDetails    = new List<String>();
    private Integer totalRecordErrors    = 0;

    // ----------------------------------------------------------------------
    // START: static SOQL (no dynamic string), only the fields we actually use
    // ----------------------------------------------------------------------
    global Database.QueryLocator start(Database.BatchableContext bc) {
        return Database.getQueryLocator([
            SELECT Id, Description, NumberOfEmployees,
                   (SELECT Id, LastName FROM Contacts)
            FROM Account
        ]);
    }

    // ----------------------------------------------------------------------
    // EXECUTE: bulkified - collect first, single DML per object outside loops
    // ----------------------------------------------------------------------
    global void execute(Database.BatchableContext bc, List<Account> scope) {
        List<Account> accountsToUpdate = new List<Account>();
        List<Contact> contactsToUpdate = new List<Contact>();

        for (Account acc : scope) {
            acc.Description       = ACCOUNT_DESCRIPTION;
            acc.NumberOfEmployees = ACCOUNT_EMPLOYEE_COUNT;
            accountsToUpdate.add(acc);

            if (acc.Contacts != null) {
                for (Contact con : acc.Contacts) {
                    con.LastName = CONTACT_LAST_NAME;
                    contactsToUpdate.add(con);
                }
            }
        }

        // Guard empty lists, then partial-update (allOrNothing = false)
        if (!accountsToUpdate.isEmpty()) {
            handleSaveResults(
                Database.update(accountsToUpdate, false),
                successfulAccountIds,
                failedAccountIds
            );
        }
        if (!contactsToUpdate.isEmpty()) {
            handleSaveResults(
                Database.update(contactsToUpdate, false),
                successfulContactIds,
                failedContactIds
            );
        }
    }

    // ----------------------------------------------------------------------
    // Helper: actually logs errors instead of silently swallowing them
    // ----------------------------------------------------------------------
    private void handleSaveResults(Database.SaveResult[] results,
                                   Set<Id> successIds,
                                   Set<Id> failureIds) {
        for (Database.SaveResult result : results) {
            if (result.isSuccess()) {
                successIds.add(result.getId());
            } else {
                failureIds.add(result.getId());
                totalRecordErrors++;
                for (Database.Error err : result.getErrors()) {
                    String detail = 'Record ' + result.getId()
                        + ' [' + err.getStatusCode() + '] '
                        + err.getMessage();
                    System.debug(LoggingLevel.ERROR, detail);
                    if (errorDetails.size() < MAX_ERRORS_IN_EMAIL) {
                        errorDetails.add(detail);
                    }
                }
            }
        }
    }

    // ----------------------------------------------------------------------
    // FINISH: safe query, null-checked email, correctly labelled summary
    // ----------------------------------------------------------------------
    global void finish(Database.BatchableContext bc) {
        List<AsyncApexJob> jobs = [
            SELECT Id, Status, NumberOfErrors,
                   JobItemsProcessed, TotalJobItems, CreatedBy.Email
            FROM AsyncApexJob
            WHERE Id = :bc.getJobId()
        ];

        if (jobs.isEmpty() || String.isBlank(jobs[0].CreatedBy.Email)) {
            System.debug(LoggingLevel.WARN,
                'batchUpdateAccountsContacts: no job or submitter email found, skipping notification.');
            return;
        }

        AsyncApexJob job = jobs[0];

        List<String> bodyLines = new List<String>{
            'The batch Apex job has finished.',
            '',
            'Status: '            + job.Status,
            'Batches processed: ' + job.JobItemsProcessed + ' of ' + job.TotalJobItems,
            'Chunk-level errors (AsyncApexJob): ' + job.NumberOfErrors,
            '',
            'Accounts updated successfully: ' + successfulAccountIds.size(),
            'Accounts failed:               ' + failedAccountIds.size(),
            'Contacts updated successfully: ' + successfulContactIds.size(),
            'Contacts failed:               ' + failedContactIds.size(),
            'Total record-level DML failures: ' + totalRecordErrors
        };

        if (!errorDetails.isEmpty()) {
            bodyLines.add('');
            bodyLines.add('First ' + errorDetails.size() + ' record error(s):');
            bodyLines.addAll(errorDetails);
        }

        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        mail.setToAddresses(new String[] { job.CreatedBy.Email });
        mail.setSubject('Batch Update Accounts and Contacts - ' + job.Status);
        mail.setPlainTextBody(String.join(bodyLines, '\n'));

        try {
            Messaging.SendEmailResult[] emailResults =
                Messaging.sendEmail(new Messaging.SingleEmailMessage[] { mail });
            for (Messaging.SendEmailResult res : emailResults) {
                if (!res.isSuccess()) {
                    System.debug(LoggingLevel.ERROR,
                        'Failed to send batch completion email: ' + res.getErrors());
                }
            }
        } catch (Exception ex) {
            System.debug(LoggingLevel.ERROR,
                'Exception sending batch completion email: ' + ex.getMessage());
        }
    }

    // ----------------------------------------------------------------------
    // SCHEDULABLE: allows System.schedule(...) to launch this batch
    // ----------------------------------------------------------------------
    global void execute(SchedulableContext sc) {
        Database.executeBatch(new batchUpdateAccountsContacts(), BATCH_SCOPE_SIZE);
    }
}