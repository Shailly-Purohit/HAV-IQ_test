/**
 * @description Tests for TriggerDec3 — covers both branches of the before-insert default.
 */
@isTest
private class TriggerDec3Test {

    @isTest
    static void testBeforeInsert_BlankDescription_SetsDefault() {
        Account a = new Account(Name = 'Test Dec-3');

        Test.startTest();
        insert a;
        Test.stopTest();

        Account inserted = [SELECT Id, Description FROM Account WHERE Id = :a.Id];
        Assert.areEqual('Created Dec-3', inserted.Description, 'Description should default when blank');
    }

    @isTest
    static void testBeforeInsert_WithDescription_Preserves() {
        Account a = new Account(Name = 'Test Dec-3 With Desc', Description = 'Original');

        Test.startTest();
        insert a;
        Test.stopTest();

        Account inserted = [SELECT Id, Description FROM Account WHERE Id = :a.Id];
        Assert.areEqual('Original', inserted.Description, 'Existing description should be preserved');
    }
}