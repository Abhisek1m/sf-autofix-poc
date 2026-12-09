// Reproduces KAN-5: 120 Tasks in one insert. A LimitException cannot be caught,
// so the script ends with the error and the whole transaction rolls back (no data is kept).
Account a = new Account(Name = 'Repro KAN-5 Account', Industry = 'Banking');
insert a;
List<Task> tasks = new List<Task>();
for (Integer i = 0; i < 120; i++) {
    tasks.add(new Task(Subject = 'Repro KAN-5 ' + i, WhatId = a.Id));
}
insert tasks;
System.debug('RESULT KAN-5: NOT reproduced (120 Tasks inserted)');
