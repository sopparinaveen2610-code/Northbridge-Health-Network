@IsTest public class NBTestFactory {
 public static List<Appointment__c> bookings(Integer count){
 Patient__c p=new Patient__c(First_Name__c='Bulk',Last_Name__c='Patient',Phone__c='0000000000',Email__c='bulk@example.com',Date_of_birth__c=Date.newInstance(2000,1,1),Patient_Status__c='Active'); insert as system p;
 Doctor__c d=new Doctor__c(Doctor_Name__c='Bulk Doctor',Specialization__c='Cardiology',Phone__c='0000000000',Experience__c=5,Medical_Registration_Number__c='BULK-001',Doctor_Status__c='Active',Consultation_fee__c=500); insert as system d;
 Department__c dep=new Department__c(Name='Bulk Cardiology',location__c='Demo',Department_Status__c='Active'); insert as system dep;
 List<Availability_Slots__c> slots=new List<Availability_Slots__c>(); Datetime start=System.now().addDays(2); for(Integer i=0;i<count;i++) slots.add(new Availability_Slots__c(Doctor__c=d.Id,Start_Time__c=start.addMinutes(i*30),End_Time__c=start.addMinutes((i+1)*30),Slot__c='Available')); insert as system slots;
 List<Appointment__c> rows=new List<Appointment__c>(); for(Availability_Slots__c s:slots) rows.add(new Appointment__c(Patient__c=p.Id,Doctor__c=d.Id,Department__c=dep.Id,Booking_Slot__c=s.Id,Reason_for_Visit__c='Bulk demo')); return rows;
 }
}