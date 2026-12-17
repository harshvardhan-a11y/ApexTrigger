@IsTest
private class AccountTriggerTest {
    @IsTest
    static void setsDescriptionWhenBlank() {
        Account accountRecord = new Account(Name = 'Test Account');

        insert accountRecord;

        Account insertedAccount = [
            SELECT Description
            FROM Account
            WHERE Id = :accountRecord.Id
        ];
        System.assertEquals('Created by AccountTrigger from salckbot', insertedAccount.Description);
    }

    @IsTest
    static void preservesExistingDescription() {
        Account accountRecord = new Account(
            Name = 'Test Account With Description',
            Description = 'Provided description'
        );

        insert accountRecord;

        Account insertedAccount = [
            SELECT Description
            FROM Account
            WHERE Id = :accountRecord.Id
        ];
        System.assertEquals('Provided description', insertedAccount.Description);
    }
}
