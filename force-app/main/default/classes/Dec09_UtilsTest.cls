/**
 * @description Tests for Dec09_Utils.
 */
@isTest
private class Dec09_UtilsTest {

    @isTest
    static void testFormatMessage_WithName_ReturnsGreeting() {
        Test.startTest();
        String result = Dec09_Utils.formatMessage('  World  ');
        Test.stopTest();

        Assert.areEqual('Hello, World!', result, 'Should trim and greet by name');
    }

    @isTest
    static void testFormatMessage_BlankName_ReturnsFriend() {
        Test.startTest();
        String result = Dec09_Utils.formatMessage('   ');
        Test.stopTest();

        Assert.areEqual('Hello, friend!', result, 'Blank name should default to friend');
    }
}