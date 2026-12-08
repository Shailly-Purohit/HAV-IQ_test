/**
 * @description Tests for Dec08_Utils.
 */
@isTest
private class Dec08_UtilsTest {

    @isTest
    static void testFormatLabel_WithValue_ReturnsFormatted() {
        Test.startTest();
        String result = Dec08_Utils.formatLabel('Status', '  Active  ');
        Test.stopTest();

        Assert.areEqual('Status: Active', result, 'Should trim and format');
    }

    @isTest
    static void testFormatLabel_BlankValue_ReturnsNonePlaceholder() {
        Test.startTest();
        String result = Dec08_Utils.formatLabel('Status', '   ');
        Test.stopTest();

        Assert.areEqual('Status: (none)', result, 'Blank value should return (none)');
    }
}