public class elfLCXVisualforceContainer { 
/*
* (c)2012-2016 elastify GmbH & Co. KG
* All rights reserved.
*
* THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS" AND
* ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
* OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL
* THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL,
* EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS
* OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY
* OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
* ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.


<class name="elfLCXVisualforceContainer" >
	<description>
		
		C A U T I O N  !
		==============================================================================================
		
		██████╗  ██████╗ ███╗   ██╗██╗████████╗    ███████╗██████╗ ██╗████████╗    ████████╗██╗  ██╗██╗███████╗    ███████╗██╗██╗     ███████╗    ██╗
		██╔══██╗██╔═══██╗████╗  ██║██║╚══██╔══╝    ██╔════╝██╔══██╗██║╚══██╔══╝    ╚══██╔══╝██║  ██║██║██╔════╝    ██╔════╝██║██║     ██╔════╝    ██║
		██║  ██║██║   ██║██╔██╗ ██║╚═╝   ██║       █████╗  ██║  ██║██║   ██║          ██║   ███████║██║███████╗    █████╗  ██║██║     █████╗      ██║
		██║  ██║██║   ██║██║╚██╗██║      ██║       ██╔══╝  ██║  ██║██║   ██║          ██║   ██╔══██║██║╚════██║    ██╔══╝  ██║██║     ██╔══╝      ╚═╝
		██████╔╝╚██████╔╝██║ ╚████║      ██║       ███████╗██████╔╝██║   ██║          ██║   ██║  ██║██║███████║    ██║     ██║███████╗███████╗    ██╗
		╚═════╝  ╚═════╝ ╚═╝  ╚═══╝      ╚═╝       ╚══════╝╚═════╝ ╚═╝   ╚═╝          ╚═╝   ╚═╝  ╚═╝╚═╝╚══════╝    ╚═╝     ╚═╝╚══════╝╚══════╝    ╚═╝

		(IF YOU ARE NO FRAMEWORK AUTHOR)
		
	<description>
	<require>
	</require>
	<changelog>
		<v n="1.0.0"> refactored from elfLC_containerVisualforce											(2019-05-03, heim) </v>
		<v n="0.1.0"> started track																			(2016-12-01, heim) </v>
	</changelog>
</class>
*/
	
	@AuraEnabled public static Map<String,Object> Load(Map<String,Object> params) {params = xt.initParams(params);
		String						soql								= '';
		try{
		// ______________________________________________________________
		// PARAMS
			String 					recordId 							= (String)		  (xt.initFrom(params		, 'recordId' 			   				, null));
			String 					referenceField 						= (String)		  (xt.initFrom(params		, 'referenceField' 			   			, ''));


			SObject 				record								= null; 
			String 					recordObjectName					= null; 
			if(recordId!=null && recordId!=''){
				recordObjectName										= xs.getSObjectType( recordId ); 
				soql = 'select '
						+ ' *.not(elfMapGeolocation__c) ' 
						+ ' from ' + recordObjectName + ' '
						+ ' where Id = \''+recordId+'\' '
						+ ' limit 1 ' 
				;
				record 													= ( xs.query(soql) )[0];
			}
		// ______________________________________________________________
		// RETURN STATEMENT	
			return xt.denull(new Map<String,Object>{null=>null
				, 'recordId'							=> recordId 									// the Id of the parent record holding the list view
				, 'recordObjectName'					=> recordObjectName
				, 'record'								=> record
				, 'referenceId'							=> getItemId( recordId , referenceField  )
			});
			
		} catch(Exception e) {
			xt.logMail('elfLCXVisualforceContainer :: ERROR' , 
			''
				+ xs.soql(soql)
				+ '\n\n__________________________________________\n\n'
				+ 
				xt.dump0(e)
			);
			return xt.denull(new Map<String,Object>{null=>null
				, 'exception'							=> e 									// the Id of the parent record holding the list view
			});

		}

		//return null;

	}	

    @AuraEnabled public static String getItemId( Id itemId, String referenceField ) {
        String  	itemType				= xs.getObjectType( itemId );
        SObject 	item 					= null;
        Id			referenceId 			= null; 
		String		referenceType			= null;


        if( referenceField!=null && referenceField!='') {
        	item 		= xs.query( 'select *.not(elfMapGeolocation__c) from '+itemType+' where Id = \''+itemId+'\' ' )[0];
        	referenceId = (Id)item.get( referenceField ); 
        	referenceType = xs.getObjectType( referenceId );
        	return (Id)xs.query( 'select *.not(elfMapGeolocation__c) from '+referenceType+' where Id = \''+referenceId+'\' ' )[0].get('Id');
        } else {
			// return (Id)item.get('Id'); 
			return itemId; 
        }
    }

	
}