/**
 * @description Utility class — Dec-08 demo.
 */
public with sharing class Dec08_Utils {
    public static String formatLabel(String prefix, String value) {
        if (String.isBlank(value)) {
            return prefix + ': (none)';
        }
        return prefix + ': ' + value.trim();
    }
}