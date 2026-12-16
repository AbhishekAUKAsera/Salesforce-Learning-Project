trigger MyFirstTrigger on Account (before insert, before Update) {
    
    for(Account acc : Trigger.New)
    {
        acc.Name = 'My First trigger';
    }

}