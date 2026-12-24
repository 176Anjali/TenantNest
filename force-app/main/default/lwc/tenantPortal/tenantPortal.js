import { LightningElement, wire, api } from 'lwc';

import getMyLeases from '@salesforce/apex/TenantPortalController.getMyLeases';
import getMyPayments from '@salesforce/apex/TenantPortalController.getMyPayments';

export default class TenantPortal extends LightningElement {

    @api recordId;

    @wire(getMyLeases, { tenantId: '$recordId' })
    leases;

    @wire(getMyPayments, { tenantId: '$recordId' })
    payments;

    get hasLeases() {
        return this.leases?.data?.length > 0;
    }

    get hasPayments() {
        return this.payments?.data?.length > 0;
    }

    get leaseError() {
        return this.leases?.error;
    }

    get paymentError() {
        return this.payments?.error;
    }
}