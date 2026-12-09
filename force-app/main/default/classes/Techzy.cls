public with sharing class Techzy {
    /**
     * Finds up to 50 Accounts whose names contain the supplied text.
     * Suitable for use from an LWC or another Apex class.
     */
    @AuraEnabled(cacheable=true)
    public static List<Account> searchAccounts(String searchTerm) {
        if (String.isBlank(searchTerm)) {
            return new List<Account>();
        }

        String namePattern = '%' + searchTerm.trim() + '%';
        return [
            SELECT Id, Name, Phone, Website
            FROM Account
            WHERE Name LIKE :namePattern
            ORDER BY Name
            LIMIT 50
        ];
    }
}

// Sample apex code created by Praveen Kumar