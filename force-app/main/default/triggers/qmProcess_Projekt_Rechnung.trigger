trigger qmProcess_Projekt_Rechnung on Projekt_Rechnung__c (after delete, after insert, after undelete, after update, before delete, before insert, before update) { 
	elfProcessFramework.dispatcher();
}