public class elfBatchFramework {
//_______________________________________________________________________________________________________________
/*
* (c)2012-2017 elastify GmbH & Co. KG
* All rights reserved.

<class name="" longname="">
	<description>

        ...

	</description>
	<require>
	</require>
	<changelog>
		<v n="0.1.0"> created																				(2016-06-15, heim) </v>
	</changelog>
</class>
*/
//_______________________________________________________________________________________________________________


	

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Job Status
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
    public static AsyncApexJob getAsyncApexJob(Database.BatchableContext bc) {
        return [
            SELECT Id, Status, NumberOfErrors, JobItemsProcessed, TotalJobItems, CreatedBy.Email
            FROM AsyncApexJob WHERE Id = :bc.getJobId()
        ];
    }

	

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Logs
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

	public class log {
		public	SObject			dbo 						= null; // this can be actualle polymorphic. It can log into any object providing the required fields
		public	String			dboType						= null;

		public log( String name ) {
			this.dbo							= xs.newSObject('elfLocalLog__c');
			this.dbo.put('Name__c'				, name); 
			insert this.dbo;
			this.init();
		}
		
		public log( SObject dbo ) {
			this.dbo							= dbo;
			this.init();
		}
		
		public void init() {
	        this.dboType						= xs.getType( this.dbo );
			Id 				dboId	   			= (Id)this.dbo.get('Id');
	        this.dbo       						= Database.query( xs.soql('SELECT * FROM ' + this.dboType + ' WHERE Id = :dboId '));
	            this.dbo.put('TimestampStart__c', (Decimal)xt.getTimestamp() );
	        this.append( ''+'JOB :\n'+' > starting job : ' + 'elfBatch > '+ this.dbo.get('Name__c') + ' @ '+system.now()+'...\n' );
		}
	
		public void finish( Database.BatchableContext bc ) {
	        Id              dboId    	        = (Id)this.dbo.get('Id');
	        AsyncApexJob    aaj                 = getAsyncApexJob( bc );
	        this.dbo.put('TimestampEnd__c' 		, (Decimal)xt.getTimestamp() );
	        update this.dbo;
	        this.dbo							= Database.query(xs.soql(' SELECT * FROM  ' + this.dboType + ' WHERE Id = :dboId' ));
	        String footer = ''
	                +'\n\n'+'DONE :\n'
	                +' > the batch Apex job processed ' + aaj.TotalJobItems +' batches with '+ aaj.NumberOfErrors + ' failures.\n'
	                +' > schedule job / log : '+ (Id)this.dbo.get('Id') + '(' + this.dboType + ') ' +  ' \n'
	                +' > finished @ '+ system.now() +' ' + '\n'
	                +' > duration [sec] : '+ this.dbo.get('Duration__c') +' ' + '\n'
	        ;
	        this.append( footer );
	        elfProcessFrameworkLib.sendStatusEmail(new Map<String,Object>{null=>null
	            , 'name'            => 'elfBatch > '+ this.dbo.get('Name__c')
	            , 'status'          => aaj.Status
	            , 'body'            => this.dbo.get('Description__c')
	        });
		}
	
		public void append( String body ) {
	        if( this.dbo !=null) {
		        this.dbo.put('Description__c'	, this.dbo.get('Description__c')==null ? '' : this.dbo.get('Description__c') );
	            this.dbo.put('Description__c' 	, this.dbo.get('Description__c') + body );
	            update this.dbo;
	        }
	        // return sj;
		}
		
		
	}

	
	
	
}