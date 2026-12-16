/*
Use Case: In Source If i changed the Phone number of Account with the Same Phone number it will search for the contact in Target org and pull that Contact
 from the target org to source org.
*/
//https://www.youtube.com/watch?v=kkZYmyI8NZU&list=PLAtXxLGjeJTqxLAWbLvwpqHogbljE2sUe&index=7
//Fetching the Contact from source Org and expose it to Target Org
//Source Org: abhishek@ksolves.com(chrome)
//Target Org: abhi@bharatpur.com (Opera)
trigger AccountTriggerHandler on Account(after update) {
  List<Id> AccountIds = new List<Id>();
  if (Trigger.isAfter && Trigger.isUpdate) {
    for (Account acc : Trigger.New) {
      Account OldAcc = Trigger.oldMap.get(acc.Id);
      if (acc.Phone != oldAcc.Phone) {
        AccountIds.add(acc.Id);
      }
    }
  }
  FutureApex.futureCallout(AccountIds);
}