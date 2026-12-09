/**
 * @description Tests for Dec08_ContactTrigger.
 */
@isTest
private class Dec08_ContactTriggerTest {

    @isTest
    static void testBeforeInsert_BlankDescription_SetsDefault() {
        Contact c = new Contact(LastName = 'Dec08 Blank');

        Test.startTest();
        insert c;
        Test.stopTest();

        Contact inserted = [SELECT Id, Description FROM Contact WHERE Id = :c.Id];
        Assert.areEqual('Created Dec-08', inserted.Description, 'Description should default when blank');
    }

    @isTest
    static void testBeforeInsert_WithDescription_Preserves() {
        Contact c = new Contact(LastName = 'Dec08 Existing', Description = 'Original');

        Test.startTest();
        insert c;
        Test.stopTest();

        Contact inserted = [SELECT Id, Description FROM Contact WHERE Id = :c.Id];
        Assert.areEqual('Original', inserted.Description, 'Existing description should be preserved');
    }
}