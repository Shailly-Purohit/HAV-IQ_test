/**
 * @description Minimal standalone demo test class.
 */
@isTest
private class HelloIRISTest {

    @isTest
    static void testHello_ReturnsGreeting_Succeeds() {
        Test.startTest();
        String greeting = 'Hello, IRIS';
        Test.stopTest();

        Assert.areEqual('Hello, IRIS', greeting, 'Greeting should match expected value');
    }
}