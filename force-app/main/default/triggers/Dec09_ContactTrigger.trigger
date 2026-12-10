/**
 * @description Dec-09 demo trigger — defaults Contact.Title when blank on insert.
 */
trigger Dec09_ContactTrigger on Contact (before insert) {
    for (Contact c : Trigger.new) {
        if (String.isBlank(c.Title)) {
            c.Title = 'Dec-09 default';
        }
    }
}