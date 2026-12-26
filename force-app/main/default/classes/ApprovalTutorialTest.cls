@IsTest
public with sharing class ApprovalTutorialTest {

    @IsTest
    static void getApprovalHistory_nullAndEmptyInput_returnsEmptyMap() {
        System.assertEquals(0, ApprovalTutorial.getApprovalHistoryForCases(null).size());
        System.assertEquals(
            0,
            ApprovalTutorial.getApprovalHistoryForCases(new Set<Id>()).size()
        );
        System.assertEquals(0, ApprovalTutorial.getLatestApprovalStatusForCases(null).size());
        System.assertEquals(
            0,
            ApprovalTutorial.getLatestApprovalStatusForCases(new Set<Id>()).size()
        );
    }

    @IsTest
    static void getApprovalHistory_caseNeverSubmitted_returnsCaseWithEmptyHistory() {
        Case testCase = new Case(Subject = 'Approval history test');
        insert testCase;

        Map<Id, List<ProcessInstanceHistory>> historyByCaseId =
            ApprovalTutorial.getApprovalHistoryForCases(new Set<Id>{ testCase.Id });

        System.assertEquals(1, historyByCaseId.size());
        System.assertEquals(0, historyByCaseId.get(testCase.Id).size());
        System.assertEquals(
            false,
            ApprovalTutorial.getLatestApprovalStatusForCases(new Set<Id>{ testCase.Id })
                .containsKey(testCase.Id)
        );
    }
}
