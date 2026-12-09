// Reproduces KAN-4, KAN-6 and KAN-7. Every step is rolled back, so no data is kept.
Savepoint sp = Database.setSavepoint();

// ---- KAN-4: Opportunity without an Account ----
try {
    Opportunity o = new Opportunity(Name = 'Repro KAN-4', StageName = 'Prospecting', CloseDate = Date.today().addDays(30));
    insert o;
    System.debug('RESULT KAN-4: NOT reproduced (insert worked)');
} catch (Exception e) {
    System.debug('RESULT KAN-4: REPRODUCED -> ' + e.getTypeName() + ': ' + e.getMessage());
}

// ---- KAN-6: Closed Won blocked even though Amount is filled in ----
try {
    Account a = new Account(Name = 'Repro KAN-6 Account', Industry = 'Banking');
    insert a;
    Opportunity o = new Opportunity(Name = 'Repro KAN-6', AccountId = a.Id, StageName = 'Prospecting',
                                    CloseDate = Date.today().addDays(30), Amount = 50000);
    insert o;
    o.StageName = 'Closed Won';
    update o;
    System.debug('RESULT KAN-6: NOT reproduced (update worked)');
} catch (Exception e) {
    System.debug('RESULT KAN-6: REPRODUCED -> ' + e.getTypeName() + ': ' + e.getMessage());
}

// ---- KAN-7: Revenue per Employee with Employees = 0 ----
try {
    Account zero = new Account(Name = 'Repro KAN-7 Zero', AnnualRevenue = 1000000, NumberOfEmployees = 0);
    Account ten  = new Account(Name = 'Repro KAN-7 Ten',  AnnualRevenue = 1000000, NumberOfEmployees = 10);
    insert new List<Account>{ zero, ten };
    Map<Id, Account> saved = new Map<Id, Account>([SELECT Id, Name, Revenue_Per_Employee__c FROM Account WHERE Id IN :new List<Id>{ zero.Id, ten.Id }]);
    System.debug('RESULT KAN-7: Employees=10 -> ' + saved.get(ten.Id).Revenue_Per_Employee__c + ' (expected 100000)');
    System.debug('RESULT KAN-7: Employees=0  -> ' + saved.get(zero.Id).Revenue_Per_Employee__c + ' (null means #Error! in the UI, so REPRODUCED)');
} catch (Exception e) {
    System.debug('RESULT KAN-7: ERROR -> ' + e.getTypeName() + ': ' + e.getMessage());
}

Database.rollback(sp);
System.debug('RESULT: all test data rolled back');
