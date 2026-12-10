/**
 * @description Tests for Dec09_ContactTrigger.
 */
@isTest
private class Dec09_ContactTriggerTest {

    @isTest
    static void testBeforeInsert_BlankTitle_SetsDefault() {
        Contact c = new Contact(LastName = 'Dec09 Blank');

        Test.startTest();
        insert c;
        Test.stopTest();

        Contact inserted = [SELECT Id, Title FROM Contact WHERE Id = :c.Id];
        Assert.areEqual('Dec-09 default', inserted.Title, 'Title should default when blank');
    }

    @isTest
    static void testBeforeInsert_WithTitle_Preserves() {
        Contact c = new Contact(LastName = 'Dec09 Existing', Title = 'CEO');

        Test.startTest();
        insert c;
        Test.stopTest();

        Contact inserted = [SELECT Id, Title FROM Contact WHERE Id = :c.Id];
        Assert.areEqual('CEO', inserted.Title, 'Existing title should be preserved');
    }
}