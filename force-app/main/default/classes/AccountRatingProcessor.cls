/**
 * Queueable Apex class that processes Account records and updates their Rating to 'Hot'.
 * Implements the Finalizer interface to handle job completion and retry logic.
 */
public with sharing class AccountRatingProcessor implements Queueable, Finalizer {

    /** List of Account IDs to process */
    private List<Id> accountIds;

    /**
     * Constructor that initializes the processor with a list of Account IDs.
     * @param accountIds List of Account IDs to be processed
     */
    public AccountRatingProcessor(List<Id> accountIds){
        this.accountIds = accountIds;
    }

    /**
     * Executes the queueable job to update Account ratings.
     * Attaches this class as a finalizer to handle post-execution logic.
     * @param context The QueueableContext for the current job execution
     */
    public void execute(QueueableContext context) {

        /*
    Lines 25‑26 – Register this same instance as a finalizer. When the queueable job finishes, Salesforce will invoke 
    execute(FinalizerContext fc) on this exact object. This is the key to the retry pattern: the finalizer has access 
    to the same accountIds that were stored in the constructor.
    */

        // Attach the Same class as Finalizer
        System.attachFinalizer(this);
        
        List<Account> accounts = [SELECT Id, Rating FROM Account WHERE Id IN : accountIds];

        for(Account acc : accounts){
            acc.Rating = 'Hot';
        }
        update accounts;

    }

    /**
     * Finalizer callback executed after the queueable job completes.
     * Handles success logging and automatic retry on unhandled exceptions.
     * @param fc The FinalizerContext containing the parent job result
     * 
     * Line 43 – Finalizer.execute method. The platform calls this after the queueable’s execute finishes, regardless of 
     * whether the queueable succeeded or threw an exception. FinalizerContext gives you getResult() which tells you 
     * the outcome.
     * 
     * 
     */
    
    public void execute(FinalizerContext fc) {
        if (fc.getResult() == ParentJobResult.SUCCESS) {
           System.debug('Account Rating Updated Successfully');
        } else if(fc.getResult() == ParentJobResult.UNHANDLED_EXCEPTION){
            System.debug('Queueable failed. Retrying job...');

            System.enqueueJob(new AccountRatingProcessor(accountIds));
        }
    }
}
/*
**`AccountRatingProcessor`** is a **Queueable Apex class** that also implements the **`Finalizer`** interface. Here's what's happening:

### Where `ParentJobResult` comes from
- `ParentJobResult` is an enum value **exposed by `FinalizerContext`** (a platform-provided class in Salesforce).
- When a queueable job finishes, the framework calls `execute(FinalizerContext fc)` on any attached finalizer.
- `fc.getResult()` returns a `ParentJobResult` – either `SUCCESS` or `UNHANDLED_EXCEPTION`.

### What the code does
1. **`execute(QueueableContext context)`** – The actual work: fetches Accounts, sets Rating to 'Hot', and updates them. It also attaches itself as a finalizer via `System.attachFinalizer(this)`.

2. **`execute(FinalizerContext fc)`** – Runs after the queueable job completes:
   - If `fc.getResult() == ParentJobResult.SUCCESS` → logs success.
   - If `fc.getResult() == ParentJobResult.UNHANDLED_EXCEPTION` → **retries** the job by re‑enqueuing a new `AccountRatingProcessor` with the same `accountIds`.

### Why `System.enqueueJob(new AccountRatingProcessor(accountIds));`
Line 59 re‑queues the job **automatically when the previous run failed with an unhandled exception**. This gives the operation a simple retry mechanism without needing a separate scheduler or error‑handling class.

**In short:** `ParentJobResult` is the Salesforce platform's way of telling the finalizer whether the queueable job succeeded or failed, and the `enqueueJob` call is a built‑in retry when the job had an unhandled exception.
*/
