
import { LightningElement, api, wire } from 'lwc';
import getMyLeases from '@salesforce/apex/TenantPortalController.getMyLeases';
import submitPayment from '@salesforce/apex/TenantPortalController.submitPayment';

export default class PaymentSubmissionForm extends LightningElement {
    @api recordId;

    amount = '';
    paymentDate = '';
    selectedLease = '';
    message = '';
    isLoading = false;

    @wire(getMyLeases, { tenantId: '$recordId' })
    leases;

    get leaseOptions() {
        return (this.leases.data || []).map(lease => ({
            label: lease.Name,
            value: lease.Id
        }));
    }

    handleAmountChange(event) {
        this.amount = event.target.value;
    }

    handleDateChange(event) {
        this.paymentDate = event.target.value;
    }

    handleLeaseChange(event) {
        this.selectedLease = event.detail.value;
    }

    async handleSubmit() {
        if (!this.recordId || !this.selectedLease ||
            !this.amount || Number(this.amount) <= 0 ||
            !this.paymentDate) {
            this.message = 'Please complete all fields correctly.';
            return;
        }

        this.isLoading = true;
        this.message = '';

        try {
            await submitPayment({
                tenantId: this.recordId,
                leaseId: this.selectedLease,
                amount: Number(this.amount),
                paymentDate: this.paymentDate
            });

            this.message = 'Payment record created successfully!';
            this.amount = '';
            this.paymentDate = '';
            this.selectedLease = '';
        } catch (error) {
            console.error('Payment Error:', JSON.stringify(error));
this.message = error?.body?.message || error?.message || JSON.stringify(error);
        } finally {
            this.isLoading = false;
        }
    }
}
