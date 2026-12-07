/**
 * @description Demo test class created Dec-3.
 */
@isTest
private class ApexClassDec3 {

    @isTest
    static void testGreeting_ReturnsExpected_Succeeds() {
        Test.startTest();
        String greeting = 'Hello from Dec-3';
        Test.stopTest();

        Assert.areEqual('Hello from Dec-3', greeting, 'Greeting should match');
    }
}