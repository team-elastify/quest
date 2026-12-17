trigger qmProcess_Lead on Lead (after delete, after insert, after undelete, after update, before delete, before insert, before update) { 
	elfProcessFramework.dispatcher();
}