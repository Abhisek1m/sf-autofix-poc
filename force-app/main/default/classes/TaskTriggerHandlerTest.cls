@IsTest
private class TaskTriggerHandlerTest {

    @IsTest
    static void setsHighPriorityForBankingAccount() {
        Account acct = new Account(Name = 'Test Bank', Industry = 'Banking');
        insert acct;

        Task followUp = new Task(Subject = 'Follow up call', WhatId = acct.Id);
        insert followUp;

        Task saved = [SELECT Priority FROM Task WHERE Id = :followUp.Id];
        Assert.areEqual('High', saved.Priority, 'Banking accounts should get High priority');
    }

    @IsTest
    static void leavesTaskWithoutRelatedRecordUnchanged() {
        Task followUp = new Task(Subject = 'No related record');
        insert followUp;

        Task saved = [SELECT Priority FROM Task WHERE Id = :followUp.Id];
        Assert.areNotEqual('High', saved.Priority, 'Task without an Account should not be High');
    }
}
