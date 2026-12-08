/**
 * @description Demo trigger — Dec-08. Defaults Contact.Description when blank on insert.
 */
trigger Dec08_ContactTrigger on Contact (before insert) {
    for (Contact c : Trigger.new) {
        if (String.isBlank(c.Description)) {
            c.Description = 'Created Dec-08';
        }
    }
}