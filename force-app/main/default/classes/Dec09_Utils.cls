/**
 * @description Dec-09 utility class.
 */
public with sharing class Dec09_Utils {

    public static String formatMessage(String name) {
        if (String.isBlank(name)) {
            return 'Hello, friend!';
        }
        return 'Hello, ' + name.trim() + '!';
    }
}