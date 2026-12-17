trigger qmProcess_qmProject on qmProject__c (after delete, after insert, after undelete, after update, before delete, before insert, before update) {
	elfProcessFramework.dispatcher();
}