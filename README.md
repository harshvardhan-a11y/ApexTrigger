# ApexTrigger

A minimal Salesforce DX project demonstrating a bulk-safe Account before-insert trigger. The trigger sets `Description` to `Created by AccountTrigger` when it is blank and leaves a provided description unchanged.

The Apex test class covers both cases. Run it from an authenticated Salesforce org with:

```sh
sf apex run test --tests AccountTriggerTest --result-format human --wait 10
```
