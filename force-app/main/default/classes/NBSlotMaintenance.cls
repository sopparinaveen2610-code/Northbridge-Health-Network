public without sharing class NBSlotMaintenance extends NBMaintenanceBase {
 public override void executeTask(){ Database.executeBatch(new NBExpiredSlotBatch(),200); }
}