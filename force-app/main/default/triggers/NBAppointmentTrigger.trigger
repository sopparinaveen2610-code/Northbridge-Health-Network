trigger NBAppointmentTrigger on Appointment__c (before insert,before update,after insert,after update,after delete,after undelete){
 if(Trigger.isBefore) NBBookingService.prepare(Trigger.new,Trigger.oldMap);
 else NBBookingService.syncSlots(Trigger.isDelete?null:Trigger.new,Trigger.isInsert||Trigger.isUndelete?null:Trigger.old);
}