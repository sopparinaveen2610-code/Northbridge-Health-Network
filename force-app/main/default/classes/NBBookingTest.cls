@IsTest private class NBBookingTest {
 @IsTest static void booking(){
 Patient__c p=new Patient__c(First_Name__c='Demo',Last_Name__c='Patient',Phone__c='0000000000',Email__c='demo@example.com',Date_of_birth__c=Date.newInstance(2000,1,1),Patient_Status__c='Active'); insert as system p;
 Doctor__c d=new Doctor__c(Doctor_Name__c='Demo Doctor',Specialization__c='Cardiology',Phone__c='0000000000',Experience__c=5,Medical_Registration_Number__c='DEMO-001',Doctor_Status__c='Active',Consultation_fee__c=500);insert as system d;
 Department__c dep=new Department__c(Name='Demo Cardiology',location__c='Demo',Department_Status__c='Active');insert as system dep;
 Datetime start=System.now().addDays(2); Availability_Slots__c s=new Availability_Slots__c(Doctor__c=d.Id,Start_Time__c=start,End_Time__c=start.addMinutes(30),Slot__c='Available');insert as system s;
 Appointment__c a=new Appointment__c(Patient__c=p.Id,Doctor__c=d.Id,Department__c=dep.Id,Booking_Slot__c=s.Id,Reason_for_Visit__c='Demo');insert as system a;
 System.assertEquals('Booked',[SELECT Slot__c FROM Availability_Slots__c WHERE Id=:s.Id WITH SYSTEM_MODE].Slot__c);
 System.assertEquals(500,[SELECT Consulatation_fee__c FROM Appointment__c WHERE Id=:a.Id WITH SYSTEM_MODE].Consulatation_fee__c);
 Appointment__c duplicate=a.clone(false,false,false,false); Database.SaveResult result=Database.insert(duplicate,false,AccessLevel.SYSTEM_MODE);System.assert(!result.isSuccess());
 a.Appointment_Status__c='Cancelled';a.Cancellation_Reason__c='Demo cancellation';update as system a;System.assertEquals('Available',[SELECT Slot__c FROM Availability_Slots__c WHERE Id=:s.Id WITH SYSTEM_MODE].Slot__c);
 Referal__c r=new Referal__c(Patient__c=p.Id,Referring_doctor__c=d.Id,Department__c=dep.Id,Source_Appointment__c=a.Id,Referral_reason__c='Demo',Out_of_network__c=true);insert as system r;Referal__c saved=[SELECT Approval_Status__c,Out_of_network__c,Referral_Status__c,Priority__c,Referral_date__c FROM Referal__c WHERE Id=:r.Id WITH SYSTEM_MODE]; System.assertEquals(true,saved.Out_of_network__c); System.assertEquals('Pending Approval',saved.Approval_Status__c); System.assertEquals('New',saved.Referral_Status__c); System.assertEquals('Routine',saved.Priority__c); System.assertEquals(Date.today(),saved.Referral_date__c);
 }
}