public without sharing class NBBookingService {
 public static void prepare(List<Appointment__c> rows, Map<Id,Appointment__c> oldRows) {
  Set<Id> ids=new Set<Id>(); Set<Id> doctors=new Set<Id>();
  for(Appointment__c a:rows){if(a.Booking_Slot__c!=null) ids.add(a.Booking_Slot__c); if(a.Doctor__c!=null) doctors.add(a.Doctor__c);}
  Map<Id,Availability_Slots__c> slots=new Map<Id,Availability_Slots__c>([SELECT Id,Doctor__c,Start_Time__c,Slot__c FROM Availability_Slots__c WHERE Id IN :ids WITH SYSTEM_MODE FOR UPDATE]);
  Map<Id,Doctor__c> ds=new Map<Id,Doctor__c>([SELECT Id,Consultation_fee__c FROM Doctor__c WHERE Id IN :doctors WITH SYSTEM_MODE]);
  Set<Id> occupied=new Set<Id>(); Set<Id> own=new Set<Id>();
  for(Appointment__c a:rows) if(a.Id!=null) own.add(a.Id);
  for(Appointment__c a:[SELECT Booking_Slot__c FROM Appointment__c WHERE Booking_Slot__c IN :ids AND Id NOT IN :own AND Appointment_Status__c != 'Cancelled' WITH SYSTEM_MODE]) occupied.add(a.Booking_Slot__c);
  for(Appointment__c a:rows){
   if(a.Appointment_Status__c==null) a.Appointment_Status__c='Scheduled';
   if(a.Appointment_Type__c==null) a.Appointment_Type__c='New Consultation';
   if(a.Appointment_Status__c=='Cancelled') continue;
   if(a.Patient__c==null || a.Doctor__c==null || a.Department__c==null || a.Booking_Slot__c==null){a.addError('Select patient, doctor, department and booking slot.');continue;}
   Availability_Slots__c s=slots.get(a.Booking_Slot__c);
   if(s==null || s.Doctor__c!=a.Doctor__c || s.Start_Time__c==null || s.Slot__c=='Unavailable'){a.addError('Select a valid slot for this doctor.');continue;}
   Boolean same=oldRows!=null && oldRows.containsKey(a.Id) && oldRows.get(a.Id).Booking_Slot__c==a.Booking_Slot__c && oldRows.get(a.Id).Appointment_Status__c!='Cancelled';
   if(occupied.contains(s.Id) || (!same && s.Slot__c!='Available')){a.addError('Slot is already booked or unavailable.');continue;}
   occupied.add(s.Id); a.Appointment_Date_Time__c=s.Start_Time__c; a.Consulatation_fee__c=ds.get(a.Doctor__c).Consultation_fee__c;
  }
 }
 public static void syncSlots(List<Appointment__c> rows, List<Appointment__c> prior){
  Set<Id> ids=new Set<Id>(); if(rows!=null) for(Appointment__c a:rows) if(a.Booking_Slot__c!=null) ids.add(a.Booking_Slot__c); if(prior!=null) for(Appointment__c a:prior) if(a.Booking_Slot__c!=null) ids.add(a.Booking_Slot__c);
  Set<Id> booked=new Set<Id>(); for(AggregateResult r:[SELECT Booking_Slot__c slot FROM Appointment__c WHERE Booking_Slot__c IN :ids AND Appointment_Status__c!='Cancelled' WITH SYSTEM_MODE GROUP BY Booking_Slot__c]) booked.add((Id)r.get('slot'));
  List<Availability_Slots__c> changes=new List<Availability_Slots__c>(); for(Availability_Slots__c s:[SELECT Id,Slot__c FROM Availability_Slots__c WHERE Id IN :ids WITH SYSTEM_MODE FOR UPDATE]){String nextStatus=booked.contains(s.Id)?'Booked':(s.Slot__c=='Booked'?'Available':s.Slot__c); if(nextStatus!=s.Slot__c){s.Slot__c=nextStatus;changes.add(s);}} if(!changes.isEmpty()) update as system changes;
 }
}