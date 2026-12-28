/**
 * ApprovalTutorial
 *
 * Purpose (what the original code was trying to do):
 *   For a set of Cases, read their approval-process history — i.e. who
 *   submitted / approved / rejected each step and when — so it can be
 *   shown, reported on, or audited later.
 *
 * Important: this class only READS approval history. It does not submit
 * records for approval and it does not approve/reject them (that is
 * Approval.ProcessSubmitRequest / ProcessWorkitemRequest, or the standard
 * "Submit for Approval" action / an Approval Process defined in Setup).
 *
 * Objects involved (all system-managed, read-only via SOQL):
 *   ProcessInstance          - one row per submitted record (per submission)
 *   ProcessInstanceHistory   - one row per step/action in that submission,
 *                              exposed on ProcessInstance as StepsAndWorkItems
 * 
 * What is ProcessInstance?
ProcessInstance is a system object that Salesforce automatically creates the moment a record (here, a Case) is submitted for approval. You never insert or edit it yourself — Salesforce manages it.
 */
public with sharing class ApprovalTutorial {

    /**
     * Returns the full approval history for the given Cases, grouped by Case.
     *
     * @param caseIds  Cases to look up. Null/empty is safe and returns an empty map.
     * @return Map of Case Id -> its history steps in chronological order
     *         (oldest first). Every requested Case Id is present as a key;
     *         a Case that was never submitted has an empty list.
     */
    public static Map<Id, List<ProcessInstanceHistory>> getApprovalHistoryForCases(Set<Id> caseIds) {
        Map<Id, List<ProcessInstanceHistory>> historyByCaseId =
            new Map<Id, List<ProcessInstanceHistory>>();

        if (caseIds == null || caseIds.isEmpty()) {
            return historyByCaseId;
        }

        // Pre-seed so callers can distinguish "no history" from "not requested".
        for (Id caseId : caseIds) {
            historyByCaseId.put(caseId, new List<ProcessInstanceHistory>());
        }

        // One bulkified SOQL for all Cases (the original queried ALL Cases).
        // StepsAndWorkItems already returns real ProcessInstanceHistory rows,
        // so there is no need to fabricate new ones field-by-field.

        /*
        So: 1 Case → many ProcessInstances (one per submission attempt) → each ProcessInstance has many history steps.

What details does it give? (the fields in your SELECT)
Parent — ProcessInstance (the whole submission):

Field	What it tells you
Id	This submission's own ID
TargetObjectId	Which Case this submission belongs to — this is the link back to the Case
Status	Overall outcome of this submission: Pending, Approved, Rejected, Recalled, Submitted, Hold, etc. (actual values verified from your org)
CreatedDate	When the record was submitted for approval
SubmittedById	Which user submitted it
LastActorId	The last user who acted on it (e.g. the final approver/rejecter)
CompletedDate	When approval finished — will be null while still Pending
Child — StepsAndWorkItems → ProcessInstanceHistory (each individual step):

Field	What it tells you
StepStatus	That step's result: Started / Pending / Approved / Rejected
ActorId	Who actually performed this step
OriginalActorId	Who was supposed to act (differs from ActorId if approval was delegated/reassigned)
Comments	Comment entered by the approver, e.g. "Approved, amount looks fine"
CreatedDate	When this step happened

This is a parent–child SOQL query with grouping. In one query it fetches every approval submission for the given Cases, groups all its steps under the correct Case, and returns a timeline per Case.

Step-by-step:

Outer query (FROM ProcessInstance ...) fetches one row per approval submission whose TargetObjectId is one of the requested CaseIds, oldest submission first.
Inner subquery (StepsAndWorkItems) fetches the individual approval steps belonging to each submission, also oldest first.
The loop takes each submission (pi), finds its Case's list in the pre-seeded map via pi.TargetObjectId, and appends (addAll) that submission's steps.
Net result: Map<CaseId, List<ProcessInstanceHistory>> in chronological order. Because of the ordering, if a Case was submitted twice, both submissions' steps are concatenated in the right sequence.
Example: Case 001 submitted on Jan 1 (2 steps) and again on Jan 10 (1 step) → map entry for 001 = [Jan1-Step1, Jan1-Step2, Jan10-Step1].
        */
        for (ProcessInstance pi : [
            SELECT Id, TargetObjectId, Status, CreatedDate, SubmittedById,
                   LastActorId, CompletedDate,
                   (SELECT Id, ProcessInstanceId, StepStatus, OriginalActorId,
                           ActorId, Comments, CreatedDate, SystemModStamp
                    FROM StepsAndWorkItems
                    ORDER BY CreatedDate ASC)
            FROM ProcessInstance
            WHERE TargetObjectId IN :caseIds
            ORDER BY CreatedDate ASC
        ]) {
            historyByCaseId.get(pi.TargetObjectId).addAll(pi.StepsAndWorkItems);
        }

        return historyByCaseId;
    }

    /**
     * Returns the latest approval status per Case
     * (Pending / Approved / Rejected / Removed / Started).
     *
     * @param caseIds  Cases to look up. Null/empty is safe and returns an empty map.
     * @return Map of Case Id -> latest ProcessInstance.Status.
     *         Cases with no submission are absent from the map.
     */
    public static Map<Id, String> getLatestApprovalStatusForCases(Set<Id> caseIds) {
        Map<Id, String> latestStatusByCaseId = new Map<Id, String>();

        if (caseIds == null || caseIds.isEmpty()) {
            return latestStatusByCaseId;
        }

        // Newest first: the first row seen per Case is its latest submission.
        for (ProcessInstance pi : [
            SELECT Id, TargetObjectId, Status
            FROM ProcessInstance
            WHERE TargetObjectId IN :caseIds
            ORDER BY CreatedDate DESC
        ]) {
            if (!latestStatusByCaseId.containsKey(pi.TargetObjectId)) {
                latestStatusByCaseId.put(pi.TargetObjectId, pi.Status);
            }
        }

        return latestStatusByCaseId;
    }
}
