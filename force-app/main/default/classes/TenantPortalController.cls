
public with sharing class TenantPortalController {

    @AuraEnabled(cacheable=true)
    public static List<Lease__c> getMyLeases(Id tenantId) {

        if (tenantId == null) {
            return new List<Lease__c>();
        }

        List<Tenant__c> tenants = [
            SELECT Id
            FROM Tenant__c
            WHERE Id = :tenantId
            WITH USER_MODE
        ];

        if (tenants.isEmpty()) {
            return new List<Lease__c>();
        }

        return [
            SELECT Id, Name, Unit_Number__c,
                   Start_Date__c, End_Date__c,
                   Monthly_Rent__c, Total_Paid__c,
                   Lease_Status__c
            FROM Lease__c
            WHERE Tenant__c = :tenantId
            WITH USER_MODE
            ORDER BY Start_Date__c DESC
        ];
    }

    @AuraEnabled(cacheable=true)
    public static List<Payment__c> getMyPayments(Id tenantId) {

        if (tenantId == null) {
            return new List<Payment__c>();
        }

        List<Tenant__c> tenants = [
            SELECT Id
            FROM Tenant__c
            WHERE Id = :tenantId
            WITH USER_MODE
        ];

        if (tenants.isEmpty()) {
            return new List<Payment__c>();
        }

        Set<Id> leaseIds = new Set<Id>();

        for (Lease__c lease : [
            SELECT Id
            FROM Lease__c
            WHERE Tenant__c = :tenantId
            WITH USER_MODE
        ]) {
            leaseIds.add(lease.Id);
        }

        if (leaseIds.isEmpty()) {
            return new List<Payment__c>();
        }

        return [
            SELECT Id, Name, Lease__c,
                   Amount_Due__c, Amount_Paid__c,
                   Due_Date__c, Paid_Date__c,
                   Status__c, Late_Fee__c
            FROM Payment__c
            WHERE Lease__c IN :leaseIds
            WITH USER_MODE
            ORDER BY Due_Date__c DESC
        ];
    }

    @AuraEnabled
    public static Id submitPayment(
        Id tenantId,
        Id leaseId,
        Decimal amount,
        Date paymentDate
    ) {
        if (tenantId == null || leaseId == null ||
            amount == null || amount <= 0 || paymentDate == null) {
            throw new AuraHandledException('Please enter valid payment details.');
        }

        List<Lease__c> leases = [
            SELECT Id
            FROM Lease__c
            WHERE Id = :leaseId
            AND Tenant__c = :tenantId
            WITH USER_MODE
        ];

        if (leases.isEmpty()) {
            throw new AuraHandledException('Invalid lease selection.');
        }

       Payment__c paymentRecord = new Payment__c(
    Lease__c = leaseId,
    Amount_Due__c = amount,
    Due_Date__c = paymentDate,
    Amount_Paid__c = amount,
    Paid_Date__c = paymentDate,
    Status__c = 'Pending'
);

        insert paymentRecord;
        return paymentRecord.Id;
    }

    @AuraEnabled(cacheable=true)
public static Lease__c getLeaseById(Id leaseId) {

    if (leaseId == null) {
        return null;
    }

    List<Lease__c> leases = [
        SELECT Id, Name, Unit_Number__c,
               Start_Date__c, End_Date__c,
               Monthly_Rent__c, Total_Paid__c,
               Lease_Status__c
        FROM Lease__c
        WHERE Id = :leaseId
        WITH USER_MODE
        LIMIT 1
    ];

    return leases.isEmpty() ? null : leases[0];
}

}
