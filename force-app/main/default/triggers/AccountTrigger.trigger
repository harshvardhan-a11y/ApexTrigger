trigger AccountTrigger on Account (before insert) {
    for (Account accountRecord : Trigger.new) {
        if (String.isBlank(accountRecord.Description)) {
            accountRecord.Description = 'Created by AccountTrigger from salckbot';
        }
    }
}
