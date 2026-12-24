# TenantNest – Rental Lease & Rent Collection Tracker

**A Salesforce Platform Developer Capstone Project**

TenantNest is a Salesforce-based rental property management application designed to simplify lease management, tenant information, and rent collection. It demonstrates how Salesforce Platform capabilities can support real-world Property Technology (PropTech) workflows through custom data models, automation, Apex, and Lightning Web Components.

## Project Overview

| Detail | Description |
| --- | --- |
| Project Name | TenantNest |
| Domain | Real Estate & PropTech |
| Project Type | Group Project |
| Platform | Salesforce Platform |
| Team Size | 4 Members |
| Project Status | 90% |

## Problem Statement

Property managers often rely on spreadsheets and manual processes to manage leases, track rent payments, and communicate with tenants. These methods can lead to errors, delayed reminders, and limited visibility into payment status.

TenantNest aims to provide a centralized Salesforce application to organize rental information, manage leases, track rent payments, and improve the property management workflow.

## Project Objectives

- Build a property and lease data model using Salesforce custom objects and relationships.
- Manage tenant and lease information efficiently.
- Use formula fields and roll-up summary fields for rent calculations and occupancy tracking.
- Automate monthly rent record creation using Scheduled Flows.
- Configure record-triggered flows and email alerts for rent reminders and overdue notifications.
- Develop an LWC to display rent payments due within the next seven days.
- Create reports and dashboards to monitor occupancy, collected rent, and overdue payments.

## Key Features

- **Tenant Management:** Organize tenant information.
- **Lease Management:** View and manage rental lease details.
- **Payment Submission:** Allow payment information to be submitted and validated.
- **Payment Tracking:** Track payment records and their statuses.
- **Rent Monitoring:** Display upcoming rent payments.
- **Salesforce Integration:** Use Apex and Lightning Web Components to support application functionality.

## Technology Stack

| Technology | Purpose |
| --- | --- |
| Salesforce Platform | Application platform |
| Apex | Server-side business logic |
| Lightning Web Components (LWC) | User interface |
| JavaScript | Component functionality |
| HTML & CSS | UI structure and styling |
| SOQL | Salesforce data retrieval |
| Salesforce CLI | Deployment and development |
| Git & GitHub | Version control |

## Lightning Web Components

| Component | Description |
| --- | --- |
| `tenantPortal` | Tenant-facing portal functionality |
| `paymentSubmissionForm` | Payment submission interface |
| `leaseDetailViewer` | Displays lease information |
| `rentDueThisWeek` | Displays rent payments due within the next seven days |

## Apex Controller

**TenantPortalController**

The Apex controller supports server-side operations required by the Lightning Web Components, including retrieving relevant records and handling application functionality.

## Project Team

| Member | Role |
| --- | --- |
| U Anjali | Team Leader |
| Ulfath Zaara | Team Member |
| Tanzeem Tabasum | Team Member |
| S. Ghousiya | Team Member |

## Project Structure

```text
TenantNest/
├── force-app/
│   └── main/
│       └── default/
│           ├── classes/
│           ├── lwc/
│           ├── objects/
│           ├── layouts/
│           └── tabs/
├── config/
├── scripts/
├── package.json
├── sfdx-project.json
└── README.md
```

## Setup and Deployment

### Prerequisites

- Salesforce Developer Edition org
- Salesforce CLI
- Node.js and npm
- Visual Studio Code
- Salesforce Extension Pack

### Installation

1. Clone the repository:

```bash
git clone https://github.com/176Anjali/TenantNest.git
```

1. Navigate to the project directory:

```bash
cd TenantNest
```

1. Install dependencies:

```bash
npm install
```

1. Authenticate with your Salesforce org:

```bash
sf org login web
```

1. Deploy the project:

```bash
sf project deploy start
```

1. Open your Salesforce org:

```bash
sf org open
```

## Testing

The project includes functional testing of key workflows:

- Lease details display on the Lease Record Page.
- Payment submission and record creation.
- Payment status verification.
- Validation of required payment fields.
- Lightning Web Component integration.
- Salesforce metadata deployment.

## Expected Deliverables

- TenantNest Lightning Application.
- Project documentation describing the data model, automation, and component design.
- Demonstration of key application workflows.

## Future Enhancements

- Automated monthly rent generation.
- Email notifications for upcoming and overdue payments.
- Property occupancy and rent collection dashboards.
- Maintenance request tracking.
- Role-based access improvements.

## Repository

**GitHub:** <https://github.com/176Anjali/TenantNest>

## Author

**U Anjali**  
Team Leader – TenantNest

**Project:** TenantNest – Rental Lease & Rent Collection Tracker

---

*Developed as a Salesforce Platform Developer Capstone Group Project.*
