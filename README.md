# Northbridge Health Network
### Patient Appointment & Referral Management System

A Salesforce Lightning application designed to streamline patient registration, doctor scheduling, appointment booking and specialist referral management in a healthcare network.

## Problem Statement
Manual appointment and referral workflows can result in scheduling conflicts, missed steps and fragmented information. Northbridge centralizes these workflows and automates booking validation and slot management.

## Key Features
- Patient, doctor and department management
- Doctor availability and appointment scheduling
- Automatic slot reservation and release on cancellation
- Double-booking prevention and consultation fee calculation
- Specialist referral management and approval-status initialization
- Custom Lightning Web Component for appointment booking
- Validation rules, permission sets and role definitions
- Asynchronous Apex for slot maintenance
- Five analytical reports configured in the development org

## Technology Stack
| Layer | Technology |
|---|---|
| Platform | Salesforce Developer Edition, Lightning Experience |
| Frontend | Lightning Web Components, HTML, CSS, JavaScript |
| Backend | Apex classes and triggers |
| Database | Salesforce custom objects, SOQL |
| Automation | Apex, Salesforce Flow (draft screen flow) |
| Security configuration | Permission sets, roles, custom permission |
| Development | Salesforce CLI, VS Code, Git, GitHub |

## Architecture
```mermaid
flowchart TD
    U[Front Desk User] --> L[Lightning Booking Component]
    L --> D[Lightning Data Service]
    D --> A[Appointment Object]
    A --> T[Apex Trigger and Booking Service]
    T --> S[Availability Slots]
    T --> P[Doctor and Patient Records]
    R[Referral Object] --> RT[Referral Trigger]
    A --> Q[Salesforce Reports]
    R --> Q
```

## Data Model
| Object API name | Purpose |
|---|---|
| Patient__c | Patient information |
| Doctor__c | Doctor details and specialization |
| Department__c | Healthcare departments |
| Doctor_Department__c | Doctor-to-department junction |
| Availability_Slots__c | Doctor availability |
| Appointment__c | Appointment records |
| Referal__c | Specialist referral records |

The legacy Availability_Slot__c object is retained for compatibility; the booking workflow uses Booking_Slot__c linked to Availability_Slots__c.

## Repository Structure
```text
force-app/main/default/
  applications/     Lightning application
  classes/          Apex services and tests
  triggers/         Record automation
  objects/          Custom objects and fields
  lwc/              Appointment booking component
  flows/            Screen flow metadata
  flexipages/       Lightning pages
  permissionsets/   Access configuration
  roles/            Role definitions
  queues/           Referral queue
  layouts/          Record layouts
  tabs/             Navigation tabs
config/             Scratch org configuration
sfdx-project.json   Salesforce project configuration
```

## Deployment
Prerequisites: Git, Salesforce CLI and a compatible Salesforce development org with appropriate permissions.

```bash
git clone https://github.com/sopparinaveen2610-code/Northbridge-Health-Network.git
cd Northbridge-Health-Network
sf org login web --alias NorthbridgeTarget
sf project deploy start --source-dir force-app --target-org NorthbridgeTarget --dry-run --test-level RunLocalTests --wait 10
```

After successful validation, deploy by removing `--dry-run`. Assign appropriate permission sets and configure app access, users and demo records in the target org. A fresh-org deployment has not yet been verified.

## Testing Results
The development org reported five passing Apex tests, 100% org-wide Apex coverage and a 200-record bulk appointment test. Live appointment booking was also demonstrated through the Lightning component.

```bash
sf apex run test --test-level RunLocalTests --code-coverage --result-format human --wait 10 --target-org NorthbridgeTarget
```

## Current Status and Limitations
The core application is deployed and operational in the development org. The screen flow is deployed in draft status. Reports were configured in the org but their metadata is not yet included in this repository. Advanced approval automation, full role-based user acceptance testing, dashboard verification and fresh-org deployment verification remain outstanding.

This is an academic demonstration using fictional patient data, not a production clinical system. Do not commit real patient information or Salesforce credentials.

## Author
S. Naveen — 23P61A12A9
