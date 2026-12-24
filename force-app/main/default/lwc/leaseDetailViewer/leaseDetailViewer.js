
import { LightningElement, api, wire } from 'lwc';
import getLeaseById from '@salesforce/apex/TenantPortalController.getLeaseById';

export default class LeaseDetailViewer extends LightningElement {
    @api recordId;

    @wire(getLeaseById, { leaseId: '$recordId' })
    lease;

    get hasLease() {
        return !!this.lease.data;
    }

    get errorMessage() {
        return this.lease.error?.body?.message;
    }

    get isLoading() {
        return !this.lease.data && !this.lease.error;
    }
}
