import { LightningElement } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { RefreshEvent } from 'lightning/refresh';
export default class NbAppointmentBooking extends LightningElement {
 busy = false;
 message = '';
 handleSubmit(event) {
  event.preventDefault();
  if (this.busy) return;
  this.busy = true;
  this.message = '';
  const fields = {...event.detail.fields, Appointment_Status__c: 'Scheduled'};
  this.template.querySelector('lightning-record-edit-form').submit(fields);
 }
 handleSuccess(event) {
  this.busy = false;
  this.message = 'Appointment booked successfully.';
  this.template.querySelectorAll('lightning-input-field').forEach(field => field.reset());
  this.dispatchEvent(new ShowToastEvent({title:'Booking successful', message:this.message, variant:'success'}));
  this.dispatchEvent(new RefreshEvent());
 }
 handleError(event) {
  this.busy = false;
  this.message = event.detail.message || 'Booking failed. Check the selected slot and permissions.';
  this.dispatchEvent(new ShowToastEvent({title:'Booking failed', message:this.message, variant:'error'}));
 }
}