/**
 * @description Demo trigger created Dec-3. Defaults Account.Description when blank on insert.
 */
trigger TriggerDec3 on Account (before insert) {
    for (Account a : Trigger.new) {
        if (String.isBlank(a.Description)) {
            a.Description = 'Created Dec-3';
        }
    }
}