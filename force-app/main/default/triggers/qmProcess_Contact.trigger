trigger qmProcess_Contact on Contact (after delete, after insert, after undelete, after update, before delete, before insert, before update) { 
	elfProcessFramework.dispatcher();
}