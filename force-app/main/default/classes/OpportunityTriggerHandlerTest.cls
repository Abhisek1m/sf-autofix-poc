@IsTest
private class OpportunityTriggerHandlerTest {

    @IsTest
    static void setsDescriptionFromAccountIndustry() {
        Account acct = new Account(Name = 'Test Account', Industry = 'Banking');
        insert acct;

        Opportunity opp = new Opportunity(
            Name = 'Test Opportunity',
            AccountId = acct.Id,
            StageName = 'Prospecting',
            CloseDate = Date.today().addDays(30)
        );
        insert opp;

        Opportunity saved = [SELECT Description FROM Opportunity WHERE Id = :opp.Id];
        Assert.areEqual('Account industry: Banking', saved.Description, 'Description should come from the Account industry');
    }
}
